use bevy::{asset::AssetMetaCheck, prelude::*};

fn main() {
    let mut app = App::new();
    app.add_plugins(
        DefaultPlugins
            .set(WindowPlugin {
                primary_window: Some(Window {
                    fit_canvas_to_parent: true,
                    canvas: Some("#bevy".to_owned()),
                    // Keeps browser shortcuts working while the canvas has focus.
                    prevent_default_event_handling: false,
                    ..default()
                }),
                ..default()
            })
            .set(AssetPlugin {
                // Avoids extra request for every asset on the web.
                meta_check: AssetMetaCheck::Never,
                ..default()
            }),
    )
    .add_systems(Startup, setup);

    // Exiting on the web only freezes the canvas until the page is reloaded.
    #[cfg(not(target_arch = "wasm32"))]
    app.add_systems(Update, quit);

    app.run();
}

fn setup(mut commands: Commands) {
    commands.spawn(Camera2d);
    commands.spawn(Text2d::new("Hello Bevy"));
}

#[cfg(not(target_arch = "wasm32"))]
fn quit(keys: Res<ButtonInput<KeyCode>>, mut writer: MessageWriter<AppExit>) {
    if keys.just_pressed(KeyCode::Escape) {
        writer.write(AppExit::Success);
    }
}
