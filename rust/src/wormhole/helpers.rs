use crate::api::ServerConfig;
use magic_wormhole::transfer::{AppVersion, APPID};
use magic_wormhole::{transit, AppConfig};
use std::borrow::Cow;

/// generate default relay hints
pub fn gen_relay_hints(s_conf: &ServerConfig) -> anyhow::Result<Vec<transit::RelayHint>> {
    Ok(vec![transit::RelayHint::from_urls(
        None,
        [s_conf.transit_url.parse()?],
    )?])
}

/// generate default app config
pub fn gen_app_config(s_conf: &ServerConfig) -> AppConfig<AppVersion> {
    AppConfig {
        id: APPID,
        rendezvous_url: Cow::from(s_conf.rendezvous_url.clone()),
        app_version: AppVersion::default(),
    }
}

/// Strip directory components and control characters from a peer-supplied filename
/// so received files can never escape the target download directory.
pub fn sanitize_filename(raw: &str) -> String {
    let base = raw
        .rsplit(['/', '\\'])
        .find(|segment| !segment.is_empty())
        .unwrap_or("");

    let cleaned: String = base
        .chars()
        .filter(|c| !c.is_control() && *c != '\0')
        .collect();

    let trimmed = cleaned.trim();
    if trimmed.is_empty() || trimmed == "." || trimmed == ".." {
        "received_file".to_string()
    } else {
        trimmed.to_string()
    }
}

#[cfg(test)]
mod tests {
    use super::sanitize_filename;

    #[test]
    fn sanitize_strips_unix_and_windows_traversal() {
        assert_eq!(sanitize_filename("../../etc/passwd"), "passwd");
        assert_eq!(sanitize_filename(r"..\..\Windows\System32\evil.exe"), "evil.exe");
        assert_eq!(sanitize_filename("/absolute/path/photo.jpg"), "photo.jpg");
        assert_eq!(sanitize_filename("normal file (1).pdf"), "normal file (1).pdf");
    }

    #[test]
    fn sanitize_rejects_dot_and_empty_names() {
        assert_eq!(sanitize_filename(""), "received_file");
        assert_eq!(sanitize_filename("."), "received_file");
        assert_eq!(sanitize_filename(".."), "received_file");
        assert_eq!(sanitize_filename("/"), "received_file");
        assert_eq!(sanitize_filename("foo/\0bar\n.txt"), "bar.txt");
    }
}
