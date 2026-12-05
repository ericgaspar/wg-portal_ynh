#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

_ynh_config_add_nftables() {
    ynh_config_add --template="nftables.conf" --destination="/etc/nftables.d/${app}.conf"
    ynh_systemctl --service=nftables.service --action=reload
}

_ynh_config_remove_nftables() {
    ynh_safe_rm "/etc/nftables.d/${app}.conf"
    ynh_systemctl --service=nftables.service --action=reload
}

_ynh_config_restore_nftables() {
    ynh_restore "/etc/nftables.d/${app}.conf"
    ynh_systemctl --service=nftables.service --action=reload
}

interface=$(ip route | awk '/default/ { print $5 }' | head -n1)
main_domain=$(cat /etc/yunohost/current_host)
api_token=$(ynh_string_random --length=24)
api_password=$(ynh_string_random --length=24)
csrf_secret=$(ynh_string_random --length=24)
session_secret=$(ynh_string_random --length=24)
encryption_passphrase=$(ynh_string_random --length=24)