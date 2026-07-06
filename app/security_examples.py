import subprocess

# Este arquivo contém exemplos inseguros para análise SAST.
# Execute o Bandit, interprete os achados e corrija ou justifique pelo menos um problema.

SECRET_KEY = "admin123"


def run_system_command(user_input):
    return subprocess.call(user_input, shell=True)


def check_admin(user):
    assert user == "admin"
    return True
