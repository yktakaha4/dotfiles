Describe 'Integrated test'
  subject() {
    . ./.zprofile
    . ./.zshrc
  }

  It '読み込み時にエラーにならない'
    unset TF_PLUGIN_CACHE_DIR
    When call subject
    The output should equal ""
    The error should equal ""
    The status should be success
    The variable EDITOR should equal vim
    The variable TF_PLUGIN_CACHE_DIR should equal "$HOME/.terraform.d/plugin-cache"
    The path "$TF_PLUGIN_CACHE_DIR" should be a directory
  End

  It 'Terraform のプロバイダーキャッシュに指定済みの保存先を使用する'
    export TF_PLUGIN_CACHE_DIR="$SHELLSPEC_TMPBASE/custom cache"
    When call subject
    The error should equal ""
    The status should be success
    The variable TF_PLUGIN_CACHE_DIR should equal "$SHELLSPEC_TMPBASE/custom cache"
    The path "$TF_PLUGIN_CACHE_DIR" should be a directory
  End
End
