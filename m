Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267931;
	b=KZNquW+UIupv5TuMwl3T7fXIAZzbwKvAVxZw0FAemBglQprYaTukkR46TlzADxJukFgV
	 fQD2YW/ew+KZ/M63/KPpWkMOsUUP5kA6pFRL2pXrI44s6LdxVPW5pbC9CAwbc0ekpUuV9
	 JaONa/JO0ivngeXwUS7WSAYoR4q3IxPT4NvWqni/DxFRNv/K2KTToI8Yh3pS0CZ7Yt9Lp
	 aYxdemx7RxNJvSp+tb8CigKpt4E7ZxOnqhH612zc+cr3f3MjvdFfuKwPGWXpoZGCU1RtS
	 mMOj65o3x+6l9J1Cn/TIBk9BkHxjCIeqr/Z3CsOdNsBcGbBN9Qycpj0cDgtajyTMgGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267931;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IqZ3gVhFbTQzC+emiGWQmj6KmWWQmQcRak3lfYThPHg=;
	b=SkTnJExYnNnfql/Wqn0vCNAxm5t8H3Dv275UgPvOR1e7yBIIkryo7Q8Zqs5DnE0/0HPo
	 hd8Cm6WM5TiHUroYif5mzzU/zdCbJCDc+GCci2jfe5bcpf/yfXRT8QCO3ro96Q5NoAvPV
	 MQswbJ2CxMcdWATITTnQ9wzX6TIcFyf9QVSl06xTWqXb4OWuPdrCHzxuvp7GSgizCA/Uy
	 EKT8BD7BwwcWSo4FgvIam1xYmX7I8BRtDovCMcx/n+1IXJ1TSLe6SAJNSO3issRW+I1mY
	 0f3SENB/x3QIZjoEPPxOFumcpQ9JmJZCMyI9I3iBdv4DLxu2SYgegGDv1VRiUfQW9WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="STMLz/kM";
	arc=none smtp.remote-ip=91.218.175.117
Received: from mta0.migadu.com (out-117.mta0.migadu.com [91.218.175.117])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77063606A32D
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 03:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77063606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=STMLz/kM
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=42GLcIiLqy5ui/4O9dmJkQOmXjoUmroJAJh1zrWbw2A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796267928; v=1; x=1796872728;
 b=STMLz/kMBPuT3gx3t/OSGNLG3j1W2Vigqm2MfwbBZv9pFn6uSpPAqxmUJ5ie667NfY8lB6Rv
 uaOl2zorO9dbA/QJOazNwVWXVlxyWqkEp6plk/nzmQg/23BHgeaOC/Bt8wcEYS/+XK4JW6Mudmh
 zcePkKDN1tVCIO+TkOZIpw+w=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 52d892bf636a1e51;
	Thu, 03 Dec 2026 03:18:48 +0000
X-Mizu-Trace-ID: 52d892bf636a1e51
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 11:18:35 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: ramses@well-founded.dev
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Jiri Bohac <jbohac@suse.cz>, Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Shuah Khan <shuah@kernel.org>
Subject: Re: [PATCH net-next 1/2] bonding: reseed the ARP monitor when it
 starts
Message-ID: <axDfi_HcvcZoHMwe@fedora>
References: <20261201-bonding-arp-reseed-v1-0-984d4a3991cb@well-founded.dev>
 <20261201-bonding-arp-reseed-v1-1-984d4a3991cb@well-founded.dev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-bonding-arp-reseed-v1-1-984d4a3991cb@well-founded.dev>

On Tue, Dec 01, 2026 at 12:20:29PM +0200, Ramses de Norre via B4 Relay wrote:
> From: Ramses de Norre <ramses@well-founded.dev>
> 
> When a slave is enslaved while the bond is down, the ARP monitor only
> starts when the bond is brought up. When it is enslaved while the bond
> uses miimon, the ARP monitor only starts when an arp_interval is set. In
> both cases the monitor sees the timestamps that were seeded at enslave
> time, which can be arbitrarily old. The first monitor run then marks the
> UP slaves down before a single probe went out, and the bond comes back
> on whichever slave answers first. With primary_reselect=failure it can
> stay on the backup.
> 
> systemd-networkd hits this with a bond that is brought up separately,
> for example with ActivationPolicy=manual.
> 
> The fix is to reseed the slaves when the ARP monitor starts.
> 
> Link: https://lore.kernel.org/netdev/20261030-bonding-last-rx-v5-0-0b9b653f2f94@well-founded.dev/
> Signed-off-by: Ramses de Norre <ramses@well-founded.dev>
> ---
>  drivers/net/bonding/bond_main.c    | 58 ++++++++++++++++++++++++--------------
>  drivers/net/bonding/bond_options.c |  6 +++-
>  include/net/bonding.h              |  1 +
>  3 files changed, 43 insertions(+), 22 deletions(-)
> 
> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index 754048ef4835d..a015f20e0718e 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c
> @@ -1888,6 +1888,40 @@ void bond_xdp_set_features(struct net_device *bond_dev)
>  	xdp_set_features_flag(bond_dev, val);
>  }
>  
> +/* Seed a slave that is not UP outside the up window. Give a slave that is
> + * UP a full arp_missed_max window.
> + */
> +static void bond_arp_seed_slave(struct bonding *bond, struct slave *slave)
> +{
> +	unsigned long seed;
> +	int i;
> +
> +	if (slave->link == BOND_LINK_UP) {
> +		slave->last_link_up = jiffies;
> +		seed = slave->last_link_up;
> +	} else {
> +		seed = jiffies -
> +		       (2 * msecs_to_jiffies(bond->params.arp_interval) + 1);
> +	}
> +
> +	WRITE_ONCE(slave->last_rx, seed);
> +	for (i = 0; i < BOND_MAX_ARP_TARGETS; i++)
> +		WRITE_ONCE(slave->target_last_arp_rx[i], seed);
> +	WRITE_ONCE(slave->last_tx, seed);
> +}
> +
> +/* Call before recv_probe is set and arp_work is queued. */
> +void bond_arp_reseed_slaves(struct bonding *bond)
> +{
> +	struct list_head *iter;
> +	struct slave *slave;
> +
> +	ASSERT_RTNL();
> +
> +	bond_for_each_slave(bond, slave, iter)
> +		bond_arp_seed_slave(bond, slave);
> +}
> +
>  /* enslave device <slave> to bond device <master> */
>  int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  		 struct netlink_ext_ack *extack)
> @@ -1896,7 +1930,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  	const struct net_device_ops *slave_ops = slave_dev->netdev_ops;
>  	struct slave *new_slave = NULL, *prev_slave;
>  	struct sockaddr_storage ss;
> -	int res = 0, i;
> +	int res = 0;
>  
>  	if (slave_dev->type == ARPHRD_CAN ||
>  	    slave_dev->type == ARPHRD_IEEE802154 ||
> @@ -2158,26 +2192,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  					  BOND_SLAVE_NOTIFY_NOW);
>  	}
>  
> -	/* The ARP monitor's up test includes arp_interval/2 of slack, see
> -	 * bond_time_in_interval(). Seed a slave that starts DOWN outside
> -	 * that window, so it stays DOWN until it receives traffic.
> -	 */
> -	if (new_slave->link == BOND_LINK_DOWN) {
> -		new_slave->last_rx = jiffies -
> -			(2 * msecs_to_jiffies(bond->params.arp_interval) + 1);
> -	} else {
> -		/* Give a slave that starts UP a full arp_missed_max window.
> -		 * Not seeding it later than last_link_up keeps bond_arp_rcv()
> -		 * from trusting ARPs on backup slaves before the active one
> -		 * got a reply.
> -		 */
> -		new_slave->last_link_up = jiffies;
> -		new_slave->last_rx = new_slave->last_link_up;
> -	}
> -	for (i = 0; i < BOND_MAX_ARP_TARGETS; i++)
> -		new_slave->target_last_arp_rx[i] = new_slave->last_rx;
> -
> -	new_slave->last_tx = new_slave->last_rx;
> +	bond_arp_seed_slave(bond, new_slave);
>  
>  	slave_dbg(bond_dev, slave_dev, "Initial state of slave is BOND_LINK_%s\n",
>  		  new_slave->link == BOND_LINK_DOWN ? "DOWN" :
> @@ -4415,6 +4430,7 @@ static int bond_open(struct net_device *bond_dev)
>  		queue_delayed_work(bond->wq, &bond->mii_work, 0);
>  
>  	if (bond->params.arp_interval) {  /* arp interval, in milliseconds. */
> +		bond_arp_reseed_slaves(bond);
>  		queue_delayed_work(bond->wq, &bond->arp_work, 0);
>  		WRITE_ONCE(bond->recv_probe, bond_rcv_validate);
>  	}
> diff --git a/drivers/net/bonding/bond_options.c b/drivers/net/bonding/bond_options.c
> index 9efadeff6a223..1f40adc0b7fb1 100644
> --- a/drivers/net/bonding/bond_options.c
> +++ b/drivers/net/bonding/bond_options.c
> @@ -1128,6 +1128,8 @@ static int bond_option_use_carrier_set(struct bonding *bond,
>  static int bond_option_arp_interval_set(struct bonding *bond,
>  					const struct bond_opt_value *newval)
>  {
> +	bool start = !bond->params.arp_interval && newval->value;
> +
>  	netdev_dbg(bond->dev, "Setting ARP monitoring interval to %llu\n",
>  		   newval->value);
>  	WRITE_ONCE(bond->params.arp_interval, newval->value);
> @@ -1150,9 +1152,11 @@ static int bond_option_arp_interval_set(struct bonding *bond,
>  				WRITE_ONCE(bond->recv_probe, NULL);
>  			cancel_delayed_work_sync(&bond->arp_work);
>  		} else {
> +			cancel_delayed_work_sync(&bond->mii_work);
> +			if (start)
> +				bond_arp_reseed_slaves(bond);
>  			/* arp_validate can be set only in active-backup mode */
>  			WRITE_ONCE(bond->recv_probe, bond_rcv_validate);
> -			cancel_delayed_work_sync(&bond->mii_work);
>  			queue_delayed_work(bond->wq, &bond->arp_work, 0);
>  		}
>  	}
> diff --git a/include/net/bonding.h b/include/net/bonding.h
> index 5980df71a358e..fbd49a52b7378 100644
> --- a/include/net/bonding.h
> +++ b/include/net/bonding.h
> @@ -708,6 +708,7 @@ int bond_release(struct net_device *bond_dev, struct net_device *slave_dev);
>  u32 bond_xmit_hash(struct bonding *bond, struct sk_buff *skb);
>  int bond_set_carrier(struct bonding *bond);
>  void bond_select_active_slave(struct bonding *bond);
> +void bond_arp_reseed_slaves(struct bonding *bond);
>  void bond_change_active_slave(struct bonding *bond, struct slave *new_active);
>  void bond_create_debugfs(void);
>  void bond_destroy_debugfs(void);
> 
> -- 
> 2.56.1
> 
> 

Thanks for the fix.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
