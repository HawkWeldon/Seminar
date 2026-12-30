
{ pkgs ? import <nixpkgs> { config.allowUnfree = true; } }:

let
  pythonEnv = pkgs.python314.withPackages (ps: with ps; [
    # Data science
    numpy pandas matplotlib seaborn

    # Machine learning
    torch torchvision scikit-learn
    onnx onnxmltools onnxscript skl2onnx onnxruntime
    xgboost kagglehub tqdm

    # Jupyter
    jupyter ipython ipykernel notebook jupyterlab

    # Web and databases
    flask flask-sqlalchemy flask-marshmallow
    marshmallow-sqlalchemy sqlalchemy

    # Ollama and CrewAI
    ollama
    crewai
  ]);

in
pkgs.mkShell {
  packages = [
    pythonEnv
    pkgs.ollama-cuda
    pkgs.python313Packages.virtualenv
    pkgs.git
  ];

  shellHook = ''
    # Create an isolated pip environment
    if [ ! -f .venv/bin/python ]; then
      virtualenv --system-site-packages \
        -p ${pythonEnv}/bin/python .venv
    fi

    source .venv/bin/activate

    echo "Python + Ollama CUDA + CrewAI environment ready"
    echo "Python: $(python --version)"
    echo "Python executable: $(which python)"
    echo "Ollama executable: $(which ollama)"
  '';
}