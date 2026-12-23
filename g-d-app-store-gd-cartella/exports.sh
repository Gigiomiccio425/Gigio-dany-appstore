# Letto da umbrelOS. Senza shebang e senza exit.
export APP_CARTELLA_SECRET="$(derive_entropy "${app_entropy_identifier}-cartella-secret")"
