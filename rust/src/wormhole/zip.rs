use std::{
    collections::HashMap,
    fs::{self, File},
    io,
    path::PathBuf,
    rc::Rc,
};

use zip::{write::SimpleFileOptions, ZipWriter};

use crate::{
    api::{CancelToken, Events, TUpdate, Value},
    frb_generated::StreamSink,
};

/// Create a temporary ZIP archive by streaming each input file directly into the writer.
/// Returns `Ok(None)` if cancelled mid-way (cleaning up the partial archive).
pub fn create_zip_file(
    files: HashMap<String, String>,
    temp_file_path: String,
    actions: Rc<StreamSink<TUpdate>>,
    cancel: &CancelToken,
) -> anyhow::Result<Option<String>> {
    let rand = fastrand::u32(..);

    let mut temp_file = PathBuf::from(temp_file_path);
    temp_file.push(format!("wormhole-{}.zip", rand));

    let file = File::create(&temp_file)?;
    let mut zip = ZipWriter::new(file);
    let options = SimpleFileOptions::default();

    // send zip start event + nr of total files
    let _ = actions.add(TUpdate::new(
        Events::ZipFilesTotal,
        Value::Int(files.len() as i64),
    ));

    let mut file_counter = 1;

    for (fs_path, zip_path) in files.into_iter() {
        if cancel.is_cancelled() {
            drop(zip);
            let _ = fs::remove_file(&temp_file);
            return Ok(None);
        }

        let _ = actions.add(TUpdate::new(Events::ZipFiles, Value::Int(file_counter)));
        file_counter += 1;

        zip.start_file(zip_path, options)?;
        let mut f = File::open(fs_path)?;
        io::copy(&mut f, &mut zip)?;
    }

    zip.finish()?;

    let tmp_file_name = temp_file
        .to_str()
        .ok_or_else(|| anyhow::Error::msg("invalid tempfile path"))?
        .to_string();
    Ok(Some(tmp_file_name))
}
