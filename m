Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540462;
	b=VQBIdsJDKLRZEkXkUMwDcZXhnAniSSI9wyzB82nu8cRnKY7t0pe3xi+TD12sqcHJ7teP
	 rhsh4vgRi9Eb0X8QLb/SaazrtH9r1TDL+uZX/ZyRY0pLjMILONZFdw61Uckxxya6Wia7s
	 COcBl1qU5Yd5gsAWPf2fLfEbb7ggHF5xKshxWQ7ug91P0bMq2UhGJoFNW6m7htLtovl4w
	 XuSjJs9hBi4l+rM+Wypjm+UiIVvV3Otaf2dpMyV76DHK4rpDqJHLvZBUE4Ro/jBVoD5WA
	 hzKTA+BhuNZrFWRH0sXmwyquM6KNUF5g3OlWDFB1tSNj/rOHHUD9nbXEGvazrWlQPLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540462;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gzm/NEQK4vKImVFr9GLdkfIx/GaFY4B3xEd0nYE684Q=;
	b=uRH+ii/Y0HLAEJbOuSEwCzC6JULW622e557+AJriUO1AiyUbJU56nqad6Q8MvVO2RPZF
	 e91piUD9FYxD9heNkAgKRRaZ7bv0iCPGB8uFQJ/HQvnt88rWeILC7ZjYaS0GkvOAFGnUU
	 pswJ3RKhCstZCb67xHBXziYe693vwKYhyTuIw6L6AYdiXXGjEmPyZZq2rc3StWXd1ycID
	 KAQTDVgdiLjUDbkrPuj/HdYV3ZOGLQL1+A9hzD4PG18Bo/3IbWnNzoqi8bwcIfd3WmOQr
	 R8h/eZspYokLkxdZjZ9gLaZRiq2ckRh9bGVdocu5FkhdPtw4loLr9yp/cWSQhDvvtPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ld2pBtk/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C86B606A68B;
	Thu, 17 Dec 2026 20:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ld2pBtk/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 000441F000E7;
	Thu, 17 Dec 2026 20:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540461;
	bh=gzm/NEQK4vKImVFr9GLdkfIx/GaFY4B3xEd0nYE684Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ld2pBtk/lGfkJlm+X4D8enaZ0/QTG7AqukBDeWT9SVvaKrts8D8Eh3MbIaHboTBMp
	 VDVTFY6Pd6byGPWoOOIdMveigS3nMNceUSrHWSrV4w7Roo62emczdcw7sOGOcUu3W7
	 yNtL5CHFP4UNB7GSE3H2YfTcSH2INSiBuCYJkP3Zf+iD72wZ6v0T08SUNDN5RDK+P3
	 yDWhNa1GUuD6IvpbWHg44UnKOXds9nYvKw/MHK6cUTSvazafVlK81KjFEdy/SPNkLt
	 +kgfrfoyDe5TvPY9+Hk3M+pMdO1mEkAzgHCbA1mAsMIxPP8rkyl3tAf53WU8nCBCTp
	 qbmar+bswNfmA==
Subject:
 Re: [PATCH net-next v7 09/10] net: track default self FDB address ownership
From: netdev-bot+sashiko@kernel.org
To: satishkh@cisco.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, sebaddel@cisco.com,
 aradhana@cisco.com, rfaucett@cisco.com, sdf@fomichev.me, shuah@kernel.org,
 linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 20:47:40 +0000
Message-ID: <179754046055.3147.8321004599408295157@kernel.org>
In-Reply-To: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-9-242d103cf9dc@cisco.com>
References: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-9-242d103cf9dc@cisco.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Regression: self FDB entries on i40e can no longer be deleted.
- [Low] net: unaligned u8 addr arrays passed to Ethernet helpers in KUnit
  tests

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but drivers with
  their own FDB handlers still have the ownership bug this patch fixes…

--

net: track default self FDB address ownership

This patch adds an fdb_use flag to struct netdev_hw_addr. With it, the
default self FDB tracks its own reference on uc/mc address list entries,
separate from rx filter sync, upper devices and multicast memberships.
ndo_dflt_fdb_add() and ndo_dflt_fdb_del() now call a new helper,
dev_addr_fdb_update(), which returns -ENOENT on delete when the FDB holds
no reference.

> diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
> index 69978f4cab901..9fedfc53046d1 100644
> --- a/net/core/dev_addr_lists.c
> +++ b/net/core/dev_addr_lists.c

[ ... ]

> @@ -1115,6 +1117,57 @@ int dev_mc_del_global(struct net_device *dev, const unsigned char *addr)
>  }
>  EXPORT_SYMBOL(dev_mc_del_global);
>  
> +/* The default self FDB owns one reference independent of receive-mode
> + * synchronization, protocol memberships and the global multicast ioctl.
> + */
> +int dev_addr_fdb_update(struct net_device *dev, const unsigned char *addr,
> +			bool add)
> +{

[ ... ]

> +	} else {
> +		err = -ENOENT;
> +		if (!ha || !ha->fdb_use)
> +			goto out;

[Severity: High]
Does this break self FDB delete on drivers that have their own ndo_fdb_add
but no ndo_fdb_del?

i40e is one example. i40e_netdev_ops sets only .ndo_fdb_add, and
i40e_ndo_fdb_add() still adds the address directly:

drivers/net/ethernet/intel/i40e/i40e_main.c:i40e_ndo_fdb_add() {
    ...
	if (is_unicast_ether_addr(parms->addr) ||
	    is_link_local_ether_addr(parms->addr))
		err = dev_uc_add_excl(parms->dev, parms->addr);
	else if (is_multicast_ether_addr(parms->addr))
		err = dev_mc_add_excl(parms->dev, parms->addr);
    ...
}

The entry created there has refcount 1 and global_use set. Its fdb_use
stays false, because only dev_addr_fdb_update() sets it.

For "bridge fdb del <mac> dev <i40e> self", rtnl_fdb_del() falls back to
ndo_dflt_fdb_del(), which now ends up here:

rtnl_fdb_del()
  ndo_dflt_fdb_del()
    dev_addr_fdb_update(dev, addr, false)
      -> -ENOENT, since ha->fdb_use is false

Before this patch the same path called dev_uc_del()/dev_mc_del(), which
dropped the reference.

After this change, a unicast entry added through i40e_ndo_fdb_add() can
only be removed by tearing down the device, so the HW filter stays
installed. Re-adding the entry doesn't fix this either: without
NLM_F_EXCL it hits -EEXIST in __hw_addr_add_ex(), and i40e turns that
into 0. Multicast entries can still be removed with "ip maddr del", but
only because global_use happens to be set.

Could the ownership helper be exported for drivers like this? Another
option is to have i40e_ndo_fdb_add() use ndo_dflt_fdb_add().

> +
> +		ha->fdb_use = false;
> +		err = __hw_addr_del_entry(list, ha, false, false);
> +	}

[ ... ]

> diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
> index c32612840ad3e..b5fcd021f191b 100644
> --- a/net/core/rtnetlink.c
> +++ b/net/core/rtnetlink.c

[ ... ]

> @@ -4930,13 +4926,7 @@ int ndo_dflt_fdb_del(struct ndmsg *ndm,
>  		return err;
>  	}
>  
> -	if (is_unicast_ether_addr(parms->addr) ||
> -	    is_link_local_ether_addr(parms->addr))
> -		err = dev_uc_del(parms->dev, parms->addr);
> -	else if (is_multicast_ether_addr(parms->addr))
> -		err = dev_mc_del(parms->dev, parms->addr);
> -
> -	return err;
> +	return dev_addr_fdb_update(parms->dev, parms->addr, false);
>  }
>  EXPORT_SYMBOL(ndo_dflt_fdb_del);

[Severity: Medium]
This isn't a bug introduced by this patch, but drivers with their own FDB
handlers still use the pattern being replaced here.

ice_fdb_add()/ice_fdb_del() in drivers/net/ethernet/intel/ice/ice_main.c
copy the old default. Add uses dev_{uc,mc}_add_excl() and maps -EEXIST to
0 without NLM_F_EXCL. Delete uses plain dev_{uc,mc}_del().

macvlan_fdb_add()/macvlan_fdb_del() in drivers/net/macvlan.c and the
fdb_mac_learn path of qlcnic_fdb_add()/qlcnic_fdb_del() do the same.

On those devices, can an FDB delete still drop a reference held by an
IPv4/IPv6 group membership, an upper device or rx filter sync? For
example:

macvlan_fdb_del()
  dev_mc_del()
    __hw_addr_del_ex(global=false)

This decrements the refcount no matter who owns it. Deleting
01:00:5e:00:00:01 on a macvlan would then consume the IPv4 all-hosts
reference.

The commit message limits the fix to the default self FDB, so these
drivers are outside its scope, but they have the same ownership problem.

[ ... ]

> diff --git a/net/core/dev_addr_lists_test.c b/net/core/dev_addr_lists_test.c
> --- a/net/core/dev_addr_lists_test.c
> +++ b/net/core/dev_addr_lists_test.c
> @@ -602,6 +603,82 @@ static void dev_addr_test_snapshot_benchmark(struct kunit *test)
>  	rtnl_unlock();
>  }
>  
> +static void dev_addr_test_fdb_sync_owner(struct kunit *test)
> +{
> +	struct net_device *netdev = test->priv;
> +	struct dev_addr_test_priv *datp = netdev_priv(netdev);
> +	struct ndmsg ndm = { .ndm_state = NUD_PERMANENT };
> +	struct nlattr *tb[NDA_MAX + 1] = {};
> +	const u8 addr[ETH_ALEN] = { 2, 2, 2, 2, 2, 2 };
> +	struct ndo_fdb_parms parms = {
> +		.dev = netdev,
> +		.addr = addr,
> +		.flags = NLM_F_EXCL,
> +	};
> +
> +	rtnl_lock();
> +	KUNIT_EXPECT_EQ(test, 0,
> +			ndo_dflt_fdb_add(&ndm, tb, &parms));
> +	__hw_addr_sync_dev(&netdev->uc, netdev, dev_addr_test_sync,
> +			   dev_addr_test_unsync);
> +	KUNIT_EXPECT_EQ(test, BIT(2), datp->addr_seen);
> +
> +	/* Both requests run before the next receive-mode pass. */
> +	KUNIT_EXPECT_EQ(test, 0, ndo_dflt_fdb_del(&ndm, tb, &parms));
> +	KUNIT_EXPECT_EQ(test, -ENOENT,
> +			ndo_dflt_fdb_del(&ndm, tb, &parms));
> +	KUNIT_EXPECT_EQ(test, 1, netdev_uc_count(netdev));
> +
> +	parms.flags = 0;
> +	KUNIT_EXPECT_EQ(test, 0, ndo_dflt_fdb_add(&ndm, tb, &parms));
> +	parms.flags = NLM_F_EXCL;
> +	KUNIT_EXPECT_EQ(test, -EEXIST,
> +			ndo_dflt_fdb_add(&ndm, tb, &parms));
> +	__hw_addr_sync_dev(&netdev->uc, netdev, dev_addr_test_sync,
> +			   dev_addr_test_unsync);
> +	KUNIT_EXPECT_EQ(test, 0, datp->addr_unsynced);
> +	KUNIT_EXPECT_EQ(test, BIT(2), datp->addr_seen);
> +
> +	KUNIT_EXPECT_EQ(test, 0, ndo_dflt_fdb_del(&ndm, tb, &parms));
> +	__hw_addr_sync_dev(&netdev->uc, netdev, dev_addr_test_sync,
> +			   dev_addr_test_unsync);
> +	KUNIT_EXPECT_EQ(test, BIT(2), datp->addr_unsynced);
> +	KUNIT_EXPECT_EQ(test, 0, netdev_uc_count(netdev));
> +	rtnl_unlock();
> +}
> +
> +static void dev_addr_test_fdb_multicast_owner(struct kunit *test)
> +{
> +	struct net_device *netdev = test->priv;
> +	struct ndmsg ndm = { .ndm_state = NUD_PERMANENT };
> +	struct nlattr *tb[NDA_MAX + 1] = {};
> +	const u8 addr[ETH_ALEN] = { 1, 0, 0x5e, 0, 0, 0x42 };
> +	struct ndo_fdb_parms parms = {
> +		.dev = netdev,
> +		.addr = addr,
> +		.flags = NLM_F_EXCL,
> +	};
> +	int count;
> +
> +	rtnl_lock();
> +	count = netdev_mc_count(netdev);
> +	KUNIT_EXPECT_EQ(test, 0, dev_mc_add_global(netdev, addr));
> +	KUNIT_EXPECT_EQ(test, 0,
> +			ndo_dflt_fdb_add(&ndm, tb, &parms));
> +	KUNIT_EXPECT_EQ(test, 0, dev_mc_del_global(netdev, addr));
> +	KUNIT_EXPECT_EQ(test, -ENOENT, dev_mc_del_global(netdev, addr));
> +	KUNIT_EXPECT_EQ(test, count + 1, netdev_mc_count(netdev));
> +
> +	KUNIT_EXPECT_EQ(test, 0, dev_mc_add_global(netdev, addr));
> +	KUNIT_EXPECT_EQ(test, 0, ndo_dflt_fdb_del(&ndm, tb, &parms));
> +	KUNIT_EXPECT_EQ(test, -ENOENT,
> +			ndo_dflt_fdb_del(&ndm, tb, &parms));
> +	KUNIT_EXPECT_EQ(test, count + 1, netdev_mc_count(netdev));
> +	KUNIT_EXPECT_EQ(test, 0, dev_mc_del_global(netdev, addr));
> +	KUNIT_EXPECT_EQ(test, count, netdev_mc_count(netdev));
> +	rtnl_unlock();
> +}
> +
>  static struct kunit_case dev_addr_test_cases[] = {
>  	KUNIT_CASE(dev_addr_test_basic),
>  	KUNIT_CASE(dev_addr_test_sync_one),

[Severity: Low]
Both new KUnit cases declare their MAC address as a plain const u8
array, which only guarantees byte alignment. The arrays in
dev_addr_test_fdb_sync_owner() and dev_addr_test_fdb_multicast_owner()
are handed through parms.addr to ndo_dflt_fdb_add() and
ndo_dflt_fdb_del().

With this patch both of those end up in dev_addr_fdb_update(), which
calls is_multicast_ether_addr() on the address. For the
01:00:5e:00:00:42 case it also calls is_link_local_ether_addr(). Both
helpers load the address through u16 or u32 pointers, and
is_link_local_ether_addr() documents that addr must be aligned to u16.

On the netlink path that holds, since parms->addr comes from nla_data()
of NDA_LLADDR. In the tests, nothing stops the compiler from placing
the array at an odd address. On architectures without
CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS that can trap, and with
CONFIG_UBSAN_ALIGNMENT it would warn while the suite runs. This only
affects the test code, not real users.

Could both declarations get __aligned(2), the way
eth_reserved_addr_base in net/ethernet/eth.c is annotated?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc%40cisco.com
