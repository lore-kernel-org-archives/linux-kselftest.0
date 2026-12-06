Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796515661;
	b=LvFhfXoCaAl6JsmfAzVYjg4ruMDLyYXegqiXf4mZzuxrR6OCVbeN0Yw+bjM3tKHVnOLI
	 q0srpjk0Py34+G7UPW1KvNBuToL2ZzXQEiF3qLWL9tpHDtWeaA2PxN39FSoktOZzvDEHn
	 kvnTvEtCg8KfBdgAUwgw/nbcXH5PlHwCNyNXOSsghJOE8roj/MyXwsE4yWOJJ0cTtaUz/
	 EviniSoIuEHCft+m3xi1E1ke4YLuJCZLos36X8XxsOKkcuw5FIiNNLGo7cgc6UV0dJkdu
	 z/V9M/fgJdNUhpELRZKqYQDOFDDsW0Mm6XeFRBd4V6dRgNj4SH0XoIr823m92tmcjIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796515661;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=slDtqJ2D7bDzTqjdczEzxkRXDZl4dFJU1G3V4NdNRAc=;
	b=2/JKTEBwM2yvN2L5oLYSqqV6GYwkI2Knnx9Ptq2tOEyB9gp0Oczo9C7b9ni8HQwh47ox
	 ZW5mz4m+D8MhpQ7M1/0pFhpyx/sRXUX0D1tIkLTRwJbE36i7iWLDIXyNndWCrN+A18/bQ
	 M6AFLwMNOl6310Qjv2Bbymus3keWwEBCUkGttVNUUaU/R7SErfvjxJSRH0uDZ/QNpUCFS
	 Ap/gMtPVxLzEVkdATbkikas6BcCEKJdtUmgYyuloypy8jLqtH7jUZS3mepnK0c3AieOqc
	 2CxIPPscAYn15rUTc2gJ7SuvmIbuL8ttawHqex9yTrKfzeJoLx1xgHXR87bsixzH8Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvIm8Pmv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2ADD606A322;
	Sun,  6 Dec 2026 00:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvIm8Pmv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A32191F0092B;
	Sun,  6 Dec 2026 00:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796515660;
	bh=slDtqJ2D7bDzTqjdczEzxkRXDZl4dFJU1G3V4NdNRAc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lvIm8PmveSpL/tggmX+ubwK5PTBBugmk6RNAnSNlkVRpzfkfYJPkXCJSS+YEW+sk0
	 pcCPtltAAnmvAH4V9OXqgkxRhfY+qnqtrnNgw84iMIQ0CSzfdIXpUyIPs/volewbSR
	 0DnnJ33elluD73sMBHsk+wv57nPO+qRJl2HKtGGati0bnyl4dwPylsxMwXC/uvc+Uz
	 4qA6LUPYA3Sbkiz/HzEycDRVhYnQ2GLz4ZqnznwxM0EjOrxYkK4XSpYU8Y7FDse355
	 wJBAnlEYNOwYO560SXdMCFX1+ks6XO9AQA/l0TaTd18Nezgt4/xPg0V0B5QRgp7mO0
	 200xeqwsrwQWw==
Subject: Re: [PATCH net-next v5 1/6] net: guard leased queue ops against
 physical netdev unregister
From: netdev-bot+sashiko@kernel.org
To: almasrymina@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org, sdf.kernel@gmail.com,
 bobbyeshleman@meta.com, razor@blackwall.org, daniel@iogearbox.net,
 dw@davidwei.uk, asml.silence@gmail.com, axboe@kernel.dk, bestswngs@gmail.com,
 io-uring@vger.kernel.org, hawk@kernel.org, ilias.apalodimas@linaro.org
Date: Sun, 06 Dec 2026 00:07:39 +0000
Message-ID: <179651565922.3148.7652510579542585203@kernel.org>
In-Reply-To: <20261204231030.3815575-2-almasrymina@google.com>
References: <20261204231030.3815575-2-almasrymina@google.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit fixes concrete teardown races in recently merged
  queue-lease code but carries no Fixes: tag.
- [Low] The patch reports one condition, "physical lessor device has
  entered unregistration", with different user-visible errors depending…

--

net: guard leased queue ops against physical netdev unregister

This adds netdev_lock_if_alive(), which takes the instance lock and fails
if the device has entered unregistration. It is used when descending from
a leasing virtual device to the physical lessor in netif_mp_open_rxq(),
netdev_queue_get_dma_dev() and netdev_nl_bind_tx_doit().
__netif_mp_close_rxq() now clears mp_params without reconfiguring the
queue once the device is no longer alive.

> These races were identified by code inspection while adding leased-queue
> unregister support for devmem; they have not been observed in production
> or tested on real hardware. Verified with netdevsim and netkit selftests
> in nl_netdev.py and nk_qlease.py.
>
> Signed-off-by: Mina Almasry <almasrymina@google.com>

[Severity: Low]
Should this carry Fixes: tags? It repairs teardown races in recently
merged queue-lease code, and without the tags stable and backport tooling
won't pick it up for kernels that already ship queue leasing.

Going by blame on the lines being changed, the candidates look like:

Fixes: 5602ad61ebee ("net: Proxy netif_mp_{open,close}_rxq for leased queues")
Fixes: 222b5566a02d ("net: Proxy netdev_queue_get_dma_dev for leased queues")
Fixes: 1abe839b34ae ("net: devmem: support TX over NETMEM_TX_NO_DMA devices")

The unguarded netdev_lock() calls in netif_mp_open_rxq() and
netdev_queue_get_dma_dev() were also reworked by 581d28606cdd ("net:
remove the netif_get_rx_queue_lease_locked() helpers").

[ ... ]

> diff --git a/net/core/netdev-genl.c b/net/core/netdev-genl.c
> index d2ccb1090496d..87dac9c5e84c3 100644
> --- a/net/core/netdev-genl.c
> +++ b/net/core/netdev-genl.c
> @@ -1253,8 +1253,18 @@ int netdev_nl_bind_tx_doit(struct sk_buff *skb, struct genl_info *info)
>  		goto err_unlock_netdev;
>  	}
>  
> -	if (bind_dev != netdev)
> -		netdev_lock(bind_dev);
> +	if (bind_dev != netdev) {
> +		if (!netdev_lock_if_alive(bind_dev)) {
> +			err = -ENODEV;
> +			NL_SET_ERR_MSG(info->extack,
> +				       "Device is being unregistered");
> +			goto err_unlock_netdev;
> +		}
> +		if (!netif_device_present(bind_dev)) {
> +			err = -ENODEV;
> +			goto err_unlock_bind_dev;
> +		}
> +	}
>  
>  	dma_dev = netdev_queue_get_dma_dev(bind_dev, 0, NETDEV_QUEUE_TYPE_TX);
>  
> diff --git a/net/core/netdev_queues.c b/net/core/netdev_queues.c
> index 27cb6397bdd4e..c796957c07f4b 100644
> --- a/net/core/netdev_queues.c
> +++ b/net/core/netdev_queues.c
> @@ -50,7 +50,8 @@ struct device *netdev_queue_get_dma_dev(struct net_device *dev,
>  
>  	hw_rxq = __netif_get_rx_queue(dev, idx)->lease;
>  
> -	netdev_lock(hw_rxq->dev);
> +	if (!netdev_lock_if_alive(hw_rxq->dev))
> +		return NULL;

[Severity: Low]
When the lessor is dying, netdev_queue_get_dma_dev() now returns NULL.
Callers already read NULL as "no DMA capable device". Does that hide the
real error from io_uring zcrx?

io_uring/zcrx.c:zcrx_register_netdev() {
    ...
	ifq->dev = netdev_queue_get_dma_dev(ifq->netdev, if_rxq, NETDEV_QUEUE_TYPE_RX);
	if (!ifq->dev) {
		ret = -EOPNOTSUPP;
		goto netdev_put_unlock;
	}
    ...
}

This path holds only the netkit instance lock, not RTNL. A zcrx
registration on a netkit leased queue can therefore land in the window
between the physical device being set to NETREG_UNREGISTERING and the
cascaded netkit unlease. In that case it fails with -EOPNOTSUPP.

It never reaches netif_mp_open_rxq(), which this patch makes report the
same condition as -ENODEV with "Device is being unregistered".

The netif_device_present(bind_dev) check added to
netdev_nl_bind_tx_doit() above also returns -ENODEV without an extack
message. The ifindex the user passed is the netkit device, which still
exists. Would an extack message help there, since the device that went
away is one the user never named?

At this commit, bind-rx also turns the new NULL into -EOPNOTSUPP "Device
doesn't support DMA" via net_devmem_bind_dmabuf(). A later patch in this
series, "net: devmem: resolve leased RX queues to physical device on
bind", appears to fix that part. It routes bind-rx through
netdev_nl_resolve_rx_phys(), which returns -ENODEV "Device is being
unregistered". Both the zcrx -EOPNOTSUPP mapping and the missing bind-tx
extack are still there at the end of the series.

>  	idx = get_netdev_rx_queue_index(hw_rxq);
>  	dma_dev = __netdev_queue_get_dma_dev(hw_rxq->dev, idx);
>  	netdev_unlock(hw_rxq->dev);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204231030.3815575-1-almasrymina%40google.com
