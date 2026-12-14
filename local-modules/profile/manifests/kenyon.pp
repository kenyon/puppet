# @summary Manage stuff specific to my user environment
#
# @param dotfiles
#   Files to symlink in my homedir to the dotfiles git reop.
#
# @param groups
#   Groups to add my user to.
class profile::kenyon (
  Array[String[1]] $dotfiles = [],
  Array[String[1]] $groups = [],
) {
  include accounts
  include sudo

  $freebsd_path = $facts['os']['family'] ? {
    'FreeBSD' => '/usr/local',
    default   => undef,
  }

  accounts::user { 'kenyon':
    ignore_password_if_empty => true,
    password                 => '',
    comment                  => 'Kenyon Ralph',
    shell                    => "${freebsd_path}/bin/zsh",
    groups                   => $groups,
    managevim                => false,
    purge_sshkeys            => true,
    sshkeys                  => [
      'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEtv57CE3/lwNQquNFaKnGtAWCukiTzjS9HS5zZecf9x kenyon@iMac2',
      'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDw7d1d4Lhxz7wv02IEUr8ssmc/BvCVEIzFgPko7haXx kenyon@stinkbook.local',
      'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOngf+NPCrcsHcmmqqmGQss1TrZS0VCue5KsXradcIqc ed25519-key-20210606-krPhoneSE-Shelly',
      'ecdsa-sha2-nistp521 AAAAE2VjZHNhLXNoYTItbmlzdHA1MjEAAAAIbmlzdHA1MjEAAACFBADCb0qYAN831syzOgRHu4zTZmuDi849yQWfz5bKjO/l0tqbqjMepAotQcoSQk99p8cQYFu62JntXctx5aHMo6SS2AGJU2x1p4ckzFGK7odNIWGBv0plWpVCaKBikizqJNRCTnP+MapBopGrTlE9GX2qSaB2zMde/zb44GSfzfgVLDkv8Q== ecdsa-key-20261214',
      'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAII4dqbnK4NXF72lVF7wScUpGhtCfdidW6RtvXikTdBiP ed25519-key-20200720',
      'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICym4kLheyoo/sKjG3MscG0UKFTti1c3o3Zz5tgbL2N8 kralph@KRALPH',
      'ecdsa-sha2-nistp521 AAAAE2VjZHNhLXNoYTItbmlzdHA1MjEAAAAIbmlzdHA1MjEAAACFBAG4nde2H1S72LNvK6a8AxfDufmwan3jDqWIxR2hGwtvqvpz7CeNkpDcJIWXIkV4lAeH7SjsY9nojhLgycapXfXT6gHLGPBb4IKHv8AXT9JLrjKd4CkSCVEgksMHpmL+1nnhBpjRoAHAzNJEdmxyJTJCoAuSDvMMo1+mElEPzFXY4DhKMw== kralph@KRALPH',
      'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJUsK6xdkpeKqewTcSEsAJpwQdII2AnDZEAvLQozS+Rq krPhone14-Termius',
      'ecdsa-sha2-nistp521 AAAAE2VjZHNhLXNoYTItbmlzdHA1MjEAAAAIbmlzdHA1MjEAAACFBAB2HXXNWeni23BZAKu4fXvaCTrSoYk0Z63BAn1HyV7x65M7lafJXE8AJ56qoqzXYTWYT9WAMJDHtXzEiAPkqIGltwHGBbEQyU0Ho48MjoCFt5y1pn2+YW+cx42U/IPaawDyXG2ybqyGkKUwTvXazwORu6uq+qwnyZiuNpGaXNmNgvQV6Q== kenyon@iMac2.local',
      # Need https://github.com/puppetlabs/puppetlabs-sshkeys_core/pull/121
      #'ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAMwZ7mXH2NOJ3ktE8cDbjSSPy1h4C4AfsvVVw2iGcti8ur4HLDvNbD/XFDxfGEbN4lrXLATO0Nk+n8RuJEC3trpueEalAwH5rIFP3B3TgGKLAZgYkDGKRX5IBfnj1JlaJeDo8oMn1Y+X8wbyRsYLsM17gB0GckyBuRKY3B+nijdHUVmnP3En+Ur9GVx0BzxdtKnx6o/j+Q1pP6hs7F1U8L7xmRSO327XeWxtJXZfd71JemrG2sIJ7zUbWN58os67MTXUJOdKvUC58M9BgB6K6WGQlOMD4pEJU72FEkC+BalRnvxjLLKg/mwqGguqIVsPVSvnpGba8TJrRsHg2b5uuPS+AYH9/pyDLbPOrEhA6nWJaZzLwIGIeAgdf+OMwomC+ovez1g/8Nolh+EQRKuBznPOCGsRLBq2HBOqCx3WizvCwm8ipDXholhGDt8CAAMgO0U0gyX/r9ho4RYshAAc7eK24sLfQg3QzGu6jjY6mgV7QN02wGX2A/bw2cudtqX+dvQ5FhEvuxvG4BNmjLAPYpTT2hZWQLmc7i7uQS9KjkPhyI92s07a5xcStg0fi9sxTnQsvP00jcpXbahn9+0JFfh49PRkpekKwtNpERr8Bxf8Uf6W5nDFVhxLR2P/lvSq5wAVXnp+TOteNpL1/iA0hHsIAAvfEGChY79rs/cJu4LULWhQIUPIV6dbtfPwL/H6dL6Y0omlbXf9/Pplr1U1iNHdcdTo14kJpji6R60quDZh+RsEOa/NiAybwywZh2q0J4wYvNR2netppHXuFdLPZSMKFui7etb++HvVmoaFvLdGYB3z4+Mp7tEuFcvakfqLxWc6ZQuKa6ti1Ytrz/EgmYJRe5ZXqXlPuk9CcAj9H95J4nKQhzNCSt7mUmXnRSQewTS0+Tiw8MtMfWfVmWbnZ+LUMU5V5PWcnTZBgnQAS9S+MJDwB5LDLINQ13GAcx678bEctZ+QBSRBCPcRfqOAVRJ6b4w27m3d8kE6zyCNtB2lYCYIFuhxvratfauMFpRpsvLxsXWyD+A9IZ2yZvtsTwkd2LtH0aS5lDzh0ymHeCDr6aD0whL1CD15JOe9n6wx+boOjlRw9WNU0Te7C2zB/whK1ZNSD2k5RnwkwlhKlmtNTw3B02ZkeW4FwcPgeoXbE3ApbPEEJl9tht7Kb2tu6NlDwGb9c/5bCH1wGsHSzGa5LeFMmsUcFDm74OylS88gTga0/JgcVIeRKmamDCpoobnVWrLY+YIg/hbn26gLsztTpBOVLawQiekGgUtNldpCY3No/+wvaTdg+UZX3kn4vISG1W6GIMKZ2oOppw4ubHBcLCDyzdV3xqy1PbwPPeOA+3WEi5kWai5PGiDVIHzjtu3R4CGawpgUVVqEsAZdJOgCGG+nivodHgmdsNJ1+kLHnAwNLYFMHIsG1lMCDtbVqCYp05fXotwbYxdxnxACKiZ+lFr0RrlGp58bdiuyPSzb+n1JgfhTnA0O48aVGNdDUok1Ie7yQeNpi17eRljfuQRh83eKBvdk8L3TYywvSBdYmVycIk2aHX0W6gsz+SUfL0iSR7kv14cMceeIJ4M3jiQgtMTd2Ks4LCcs9Dn/dzVz4hzhIg/j9J5PuLpt6oAQePsRayteGGtjWDtzsT02m/swEy8UhgdHSfWbfyrSFvB2gvtVc1ohgIB7mMf39KsVf2JKNtVypk71J07W5+Z+w4joToVipC/z9Qb+TwfJdVjKBE6olKUQkv4HLTNai6dN8Jt8OCyVVYSAWxuowyQ7oiBOfcVHkkj8O/GHChx4zTB9z kenyon@iMac2.local',
    ],
    require                  => Class['profile::zsh'],
  }
  -> file { '/home/kenyon/.config':
    ensure => directory,
    owner  => 'kenyon',
    mode   => '0700',
  }

  [
    'bin',
    '.bundle',
    '.config/git',
    '.puppet-managed',
  ].each |String[1] $dir| {
    file { "/home/kenyon/${dir}":
      ensure  => directory,
      owner   => 'kenyon',
      mode    => '0755',
      require => Accounts::User['kenyon'],
    }
  }

  [
    'dotfiles',
    'scripts',
  ].each |String[1] $repo| {
    vcsrepo { "/home/kenyon/.puppet-managed/${repo}":
      ensure   => latest,
      provider => git,
      source   => "https://gitlab.com/kenyon/${repo}.git",
      user     => 'kenyon',
      require  => [
        Accounts::User['kenyon'],
        File['/home/kenyon/.puppet-managed'],
      ],
    }
  }

  $dotfiles.each |String[1] $dotfile| {
    file { "/home/kenyon/${dotfile}":
      ensure  => link,
      owner   => 'kenyon',
      target  => "/home/kenyon/.puppet-managed/dotfiles/${dotfile}",
      require => Vcsrepo['/home/kenyon/.puppet-managed/dotfiles'],
    }
  }

  sudo::conf { 'kenyon':
    content => 'kenyon ALL = (ALL:ALL) NOPASSWD: ALL',
  }

  if fact('service_provider') == 'systemd' {
    loginctl_user { 'kenyon':
      linger  => enabled,
      require => Accounts::User['kenyon'],
    }
  }
}
