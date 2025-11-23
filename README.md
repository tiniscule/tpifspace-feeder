# tpif.space feed client classic

- These scripts aid in setting up your current ADS-B receiver to feed [tpif.space](https://tpif.space)
- They will not disrupt any existing feed clients already present

## 1: Find coordinates / elevation:

<https://www.freemaptools.com/elevation-finder.htm>

## 2: Install the tpifspace feed client

```
curl -L -o /tmp/tpifspace-feeder.sh https://raw.githubusercontent.com/tiniscule/tpifspace-feeder/main/install.sh
sudo bash /tmp/tpifspace-feeder.sh
```

### Update the feed client without reconfiguring

```
curl -L -o /tmp/tpifspace-feeder-update.sh https://raw.githubusercontent.com/tiniscule/tpifspace-feeder/main/update.sh
sudo bash /tmp/tpifspace-feeder-update.sh
```


### If you encounter issues, please do a reboot and then supply these logs on the forum (last 20 lines for each is sufficient):

```
sudo journalctl -u tpifspace-feed --no-pager
sudo journalctl -u tpifspace-mlat --no-pager
```


### Display the configuration

```
cat /etc/default/tpifspace
```

### Changing the configuration

This is the same as the initial installation.
If the client is up to date it should not take as long as the original installation,
otherwise this will also update the client which will take a moment.

```
curl -L -o /tmp/tpifspace-feeder.sh https://raw.githubusercontent.com/tiniscule/tpifspace-feeder/main/install.sh
sudo bash /tmp/tpifspace-feeder.sh
```

### Disable / Enable tpif.space MLAT-results in your main decoder interface (readsb / dump1090-fa)

- Disable:

```
sudo sed --follow-symlinks -i -e 's/RESULTS=.*/RESULTS=""/' /etc/default/tpifspace
sudo systemctl restart tpifspace-mlat
```
- Enable:

```
sudo sed --follow-symlinks -i -e 's/RESULTS=.*/RESULTS="--results beast,connect,127.0.0.1:30104"/' /etc/default/tpifspace
sudo systemctl restart tpifspace-mlat
```

### Restart

```
sudo systemctl restart tpifspace-feed
sudo systemctl restart tpifspace-mlat
```


### Systemd Status

```
sudo systemctl status tpifspace-mlat
sudo systemctl status tpifspace-feed
```


### Removal / disabling the services:

```
sudo bash /usr/local/share/tpifspace/uninstall.sh
```

If the above doesn't work, you may be using an old version that didn't have the uninstall script, just disable the services and the scripts won't run anymore:

```
sudo systemctl disable --now tpifspace-feed
sudo systemctl disable --now tpifspace-mlat
```
