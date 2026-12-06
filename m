Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796515664;
	b=bhJyAl911hWLZN6ChFxu7GMfMrKOJwnn919jpSK2an0xvR39rl0GgQCsVvViQAPSA9g5
	 prh8GFEVyLOelZQOuzKBtpwNbK96dzClt/h7ad6jFN8fDESeERcVw/qI1wJJGlgT0+2Au
	 rTxkt+vOqLKhdgEP8o0q+6g4BP7PjTgz+0rnH9UgDw6IMJT8wAq+nqdjYCZh6WW1RwGAp
	 mK/RA8mcCUKwKklRRTzkqk/6IERohO/fZ2EcvzBhehHLI55d3Jg/1WtTyILKjyXzQCZBM
	 REwAcIAhaqRqRrwbhfzXlmP56zJ9gffSmhEqEbfVpoHUoKEZUcLsbco8j9LnmFIA4Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796515664;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=URGnOM0EI0EtcSw3Nlsx6IkODxn07SrX0PuVEFd+NGw=;
	b=JbpNjecXcTam+2H/tna4AH/A6EjbDkJ/5BE2+QUla8bbV+nqFuDa4rhbB+5V2c6KOEPZ
	 8cPSMqU+GwclO4YNp1hAhhNHamtpx1BTqnf+pmLS0SXIea607UFKqdtp4JdM9ssRwkqsl
	 ttc4KOQsxvfox39BJ5zlJmt30dl44rklK/2QFMNzmWrI9jpOu+evEoWo0aCWnRz/jZyTM
	 M6Wq5STBnBretz56w3NLovc9orRIU1kpXpgCuLQZwyEjV/zjtDkd87BFg2LuD1qKUvFSq
	 /40xgXkvuXrskoF2OKzkJa7bpEXMIIaWMacFFNU0FO2AxFOT7mkGB8npmnKlBPpSteA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWBRjVuy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F6F606A32F;
	Sun,  6 Dec 2026 00:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWBRjVuy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 042481F0092B;
	Sun,  6 Dec 2026 00:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796515664;
	bh=URGnOM0EI0EtcSw3Nlsx6IkODxn07SrX0PuVEFd+NGw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eWBRjVuyX2OvM754yqFOMq4YbLUQyGUaVcZuWOVKNlNIfMT5Lvj0LPYhxbz+D4GtX
	 r7qi8hy3I8Iv4/nNhCCA6Ggq8Tu71hZhzouXpQslIPZvuUJWu0KqtL6PAs72XlZvx4
	 kZadeCOXwvtRdRDuO+/DlfCZEbdQhU7H3XFDUlPkrgAbBywI741HrHAu4X+wXf9v4s
	 wZ4TEM6bXYrMIBdTorWZANPWvFTIzNsv/exkWu/QEvT+7/kLhr53VqKiCRPKqyFrYb
	 0cSt3XmCR2B057t7vEmhZ20Ia0e097/kKNzda6CpLIxEZG3ajIgERKLIYBSHT0NtXQ
	 TA3fgBMeFOEtQ==
Subject: Re: [PATCH net-next v5 4/6] net: devmem: synchronize and unmap all
 device bindings on unregister
From: netdev-bot+sashiko@kernel.org
To: almasrymina@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org, sdf.kernel@gmail.com,
 bobbyeshleman@meta.com, razor@blackwall.org, daniel@iogearbox.net,
 dw@davidwei.uk, asml.silence@gmail.com, axboe@kernel.dk, bestswngs@gmail.com,
 io-uring@vger.kernel.org, hawk@kernel.org, ilias.apalodimas@linaro.org
Date: Sun, 06 Dec 2026 00:07:42 +0000
Message-ID: <179651566257.3148.13711388561537542637@kernel.org>
In-Reply-To: <20261204231030.3815575-5-almasrymina@google.com>
References: <20261204231030.3815575-5-almasrymina@google.com>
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

- [Low] Issue #1 in the commit message is not a real defect, and the new
  synchronize_net() does not change what can happen.

--

net: devmem: synchronize and unmap all device bindings on unregister

This commit splits net_devmem_dev_unregister() into two passes with one
synchronize_net() between them. The first pass clears binding->vdev and
the NET_DEVMEM_BINDING_LIVE mark. The second pass unmaps every binding
whose binding->dev matches the unregistering device, including RX
bindings that still had LIVE set, and drops the netif_is_queue_leasee()
check.

> 1. For TX bindings, it clears NET_DEVMEM_BINDING_LIVE and immediately
>    calls net_devmem_dmabuf_binding_unmap() without waiting for an RCU
>    grace period, racing with in-flight net_devmem_get_binding() lookups
>    (both direct on dev and leased via binding->vdev).

[ ... ]

> diff --git a/net/core/devmem.c b/net/core/devmem.c
> index 3a894ff06b32b..a395f100d2f33 100644
> --- a/net/core/devmem.c
> +++ b/net/core/devmem.c

[ ... ]

> +	xa_unlock(&net_devmem_dmabuf_bindings);
> +
> +	if (!unmap)
> +		return;
> +
> +	/* Ensure no tx net_devmem_get_binding() are in flight after the
> +	 * mark is cleared.
> +	 */
> +	synchronize_net();
>
> -		xa_unlock(&net_devmem_dmabuf_bindings);
> -		if (!netif_is_queue_leasee(dev))
> +	xa_lock(&net_devmem_dmabuf_bindings);
> +	xa_for_each(&net_devmem_dmabuf_bindings, xa_idx, binding) {
> +		if (READ_ONCE(binding->dev) == dev) {
> +			xa_unlock(&net_devmem_dmabuf_bindings);
>  			net_devmem_dmabuf_binding_unmap(binding);

[Severity: Low]
Is the race in item 1 of the changelog accurate? The changelog doesn't
say what goes wrong when the unmap happens right after the LIVE mark is
cleared.

net_devmem_get_binding() reads the xarray entry, the LIVE mark, tx_vec,
net and uid. It compares the dev/vdev pointers and then takes a ref:

net/core/devmem.c:net_devmem_get_binding() {
    ...
	if (unlikely(!dst_dev) ||
	    unlikely(dst_dev != READ_ONCE(binding->dev) &&
		     dst_dev != READ_ONCE(binding->vdev))) {
		err = -ENODEV;
		goto out_unlock;
	}

	if (!net_devmem_dmabuf_binding_get(binding)) {
    ...
}

It never reads binding->sgt or binding->attachment. Those are the only
fields net_devmem_dmabuf_binding_unmap() tears down.

A lookup that completed before __xa_clear_mark() also still returns a
referenced binding. tcp_sendmsg_locked() keeps using it until
net_devmem_dmabuf_binding_put(), and that can be after this second pass
has unmapped it, with or without the new synchronize_net(). So waiting
for in-flight lookups doesn't seem to change whether a binding can be
used after it is unmapped.

What keeps this safe looks the same as before the patch. The device is
already closed by the time reg_state is NETREG_UNREGISTERING. Also,
validate_xmit_unreadable_skb() drops skbs whose binding->dev no longer
matches, and this pass sets binding->dev to NULL:

net/core/dev.c:validate_xmit_unreadable_skb() {
    ...
		if (net_is_devmem_iov(niov) &&
		    (net_devmem_iov_binding(niov)->direction != DMA_TO_DEVICE ||
		     READ_ONCE(net_devmem_iov_binding(niov)->dev) != dev))
			goto out_free;
    ...
}

This also goes against commit ede1618064a9 ("net: devmem: detach TX
bindings on NETDEV_UNREGISTER"), which said:

    No grace period is needed: the device is already closed, so nothing
    hands the DMA addresses to the hardware anymore, and concurrent
    senders only compare against binding->dev.

The changelog doesn't say why that reasoning no longer holds.

The v4 -> v5 notes say the barrier was added at a reviewer's request.
Could the commit message and the comment above synchronize_net() say
what it actually guarantees, which is that no new TX references are
taken after this point? As written, they suggest it closes a hazard
with the unmap. Later patches in the series leave this code unchanged.

> -		xa_lock(&net_devmem_dmabuf_bindings);
> -		WRITE_ONCE(binding->dev, NULL);
> +			xa_lock(&net_devmem_dmabuf_bindings);
> +			WRITE_ONCE(binding->dev, NULL);
> +		}
>  	}
>  	xa_unlock(&net_devmem_dmabuf_bindings);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204231030.3815575-1-almasrymina%40google.com
