Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497037;
	b=qyV4i9CH7zdebg0kT48MOxzjli56VPG149p3bxgY3fYR2izs4qPnpy/CM39iWh8BXX9J
	 QOt7/ROV9og/KIxDQ0+5bANQzFmYthl64cbVONDIYyolmZA03JvDehsnGG1mI2OWl+FxT
	 7nCdoU02xXh7uDIQY38HZafB4PCKlQG5y++i2GkEcBegBL58Dqb696vieEHxZiQR66iKH
	 Ajo5gpN5rZnsSTLs0Ud7o/6yr3XpjARXbY08PduUiLEw6IhgElsEMQOg/pABurNgPGJVM
	 2nJwmWEzeZnf2Q05ODMvtF5uB7D3+4o2RRB101x4CqpLPLk7spN95LyiXnM9uKTR++A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Iilr0tIcZiMJ2Bc0FM2J3OvaQeegh1esGH5KJam/5tE=;
	b=Y99UhbaZegf+Z5yFzylDAoPUsxL1zo1WOwu/+QR3UrJw5JsX8zeEtiW8BpugJvkOPUy9
	 p2KLqHXTFOd2XXtGGe3b4yJpuo2IkYscfqvSh+lAFShmQIK9oRsFjd2FVZWFpziXvRgrR
	 jFMV4hfY8dvpzwtH+3PCbm0UR5nzGViGCqz5HCuCjuRW4lTQYZy8Zn3GyTPzKBvFjx0qY
	 wfHmn/peXcg+iTH20DMscW9HGh70Cft/ldAr+F6WgXi5YS1A9M3RoNWupBus5K6xhLbVI
	 Fd9H3vUyEiSzKzGLuW3Tnn3yXgZH/tM5NhVXjlz4t8GIRgCY2dC0QY8t+spyumAdqrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MSSeoI9r;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4522E606A686
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 22:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4522E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MSSeoI9r
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56077555d31so64747851cf.0
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 14:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798497036; x=1799101836; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iilr0tIcZiMJ2Bc0FM2J3OvaQeegh1esGH5KJam/5tE=;
        b=MSSeoI9rr7RF2Wx/oUuKI2xHhukEnvxxdudaGdEQCUABDNxHRz4mklTzhz9wHtG0Vk
         7Q7ZFfarQACN1wVxl4gNod6eFpqoq4dvp6HhOwL0l+JLpyAaeYP/7z1qN1qbDtvvjTJ8
         XoAtaceX3wRv0zds18R5LQY/4OzKBjKtlFv8fJwvhGXvJxrtb67gUWi5XqlwBf6/JTvD
         kTm08kpzTWI5wbXfvVxXaqbWOGmkIFrlvEdbvEBGCeiQBTUxCCbDUoIVcz0KXCpbBQCG
         NrECTu2kEqSF4IEHXbVTTmC4lyw2e0J4CFVb61fhNA5VEshJswXe24WXUHs4t/O0xiHt
         G6aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798497036; x=1799101836;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iilr0tIcZiMJ2Bc0FM2J3OvaQeegh1esGH5KJam/5tE=;
        b=FHY8IXjRZdtOl17J4nSjHYY5asZA2VhWXCHkGTiPfXDBI/J6Od8B2J9G47D/qqyLer
         lgi+VWDMW0Sg+0zSr5JBjzb+AOtbw1vvuRRaueYgHBiLCisVqBSPZd6vZ01Me7672hz8
         fRKZLI5MolIOfX/MdpcCByKHqkQROm4eqvyAWR/3BR8V3maOiFcBxr8ur/nnMXrn9Ygq
         QQGKylX9Bro2ZhIT7Th/nHBPQr+9VKtGHbVGOLa6PC+lp7ntei/pSBtqBZDLq6Ps0xzd
         54KdElroqnpKeyQK82+UfI9SDKpXwGAnT+O0e1Nyc90w/z7VoMuUMc5vqXMkzukcRFL2
         qV4Q==
X-Forwarded-Encrypted: i=1; AL+hErHvg0s7WsJLtftcobIlOUh9Ps6CQRLojqj9X/R93AHDo3l6/B9JwYjm7HGXMIAOK2Ut6KXiMqH/DEJ6EukEkIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGavXlDYz/BF3jBwPXqwg1bfX8TmmQPXh8GEp6VCfsnncorpYAo
	sclaCxrzta4MTEWIVhGMWHreXfNV8ztHtORoziw+4qgOfBO6t/ATWZXO4PznovGbmg2tX89NT2s
	35dlgmW4flQ==
X-Received: from qtblm13.prod.google.com ([2002:ac8:628d:0:b0:562:3602:ad87])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5f4d:0:b0:533:3bd5:b6e0
 with SMTP id d75a77b69052e-5608f49dcb3mr346613361cf.59.1798497035526; Mon, 28
 Dec 2026 14:30:35 -0800 (PST)
Date: Mon, 28 Dec 2026 17:30:34 -0500
In-Reply-To: <20261225-auxclock_v3_netnext-v1-3-c90526c21bd4@intel.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com> <20261225-auxclock_v3_netnext-v1-3-c90526c21bd4@intel.com>
Message-ID: <willemb.2f07064fb73c7@google.com>
Subject: Re: [PATCH RFC net-next 03/10] net: Capture system counter in sk_buff
 for software timestamps
From: Willem de Bruijn <willemb@google.com>
To: Christopher S M Hall <christopher.s.hall@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, John Stultz <jstultz@google.com>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jason Xing <kerneljasonxing@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Christopher S M Hall <christopher.s.hall@intel.com>
Content-Type: text/plain; charset="utf-8"

Christopher S M Hall wrote:
> Currently, software receive timestamps are currently taken early in
> the ingress path using CLOCK_REALTIME before the destination socket is
> known. To support binding clocks other than CLOCK_REALTIME, for
> example, an auxiliary clock (CLOCK_AUX), capturing CLOCK_REALTIME is
> useless; Auxiliary clocks use an independent time base that is not
> related to CLOCK_REALTIME.
> 
> Add struct skb_swtstamp to struct sk_buff to record a 60-bit clocksource
> cycle count and 4-bit clocksource ID (cs_id == CSID_GENERIC denotes an
> uncaptured value) when the swtstamp_needed_key static branch is enabled.
> Place swtstamp immediately after the headers group before alloc_cpu and
> tail so skbuff_clear() zeroes it on allocation, and preserve or reset it
> across __copy_skb_header(), skb_clear_tstamp(), napi_reuse_skb(), and
> dev_queue_xmit_nit().
> 
> The 60/4 bit split accommodates future growth in clocksource ID values
> defined include/linux/clocksource_ids.h and sufficient counter value
> range to accommodate wrap around. A 60 bit clocksource counter value
> wraps in years.
> 
> Hook swtstamp_set() in gro_receive_skb(), napi_gro_frags(), and the four
> ingress paths alongside net_timestamp_check().
> 
> On x86_64, swtstamp packs into the end of cacheline 2 (offset 184) with
> no new alignment holes; struct sk_buff grows from 232 to 240 bytes (4
> cachelines), struct skb_shared_info remains 320 bytes, and struct
> sk_buff_fclones grows from 472 to 488 bytes (remaining 8 cachelines).
> 
> Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
> ---
>  include/linux/netdevice.h | 17 +++++++++++++++++
>  include/linux/skbuff.h    | 14 ++++++++++++++
>  net/core/dev.c            | 17 +++++++++++++++++
>  net/core/gro.c            |  3 +++
>  net/core/skbuff.c         |  1 +
>  5 files changed, 52 insertions(+)
> 
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index e7a91d3febc0..336662922f65 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -5471,6 +5471,23 @@ static inline ktime_t netdev_get_tstamp(struct net_device *dev,
>  	return hwtstamps->hwtstamp;
>  }
>  
> +DECLARE_STATIC_KEY_FALSE(swtstamp_needed_key);
> +
> +/* Capture the raw clocksource counter for later conversion by bound sockets. */
> +static __always_inline void swtstamp_set(struct sk_buff *skb)
> +{
> +	static_assert(BIT(SWTSTAMP_CSID_BITS) >= CSID_MAX);
> +
> +	/* cs_id == CSID_GENERIC (0) denotes an uncaptured counter value. */
> +	if (static_branch_unlikely(&swtstamp_needed_key) && !skb->swtstamp.cs_id) {
> +		struct system_counterval_t counterval;
> +
> +		ktime_get_system_counterval(&counterval);
> +		skb->swtstamp.cycles = counterval.cycles;
> +		skb->swtstamp.cs_id = counterval.cs_id;
> +	}
> +}
> +
>  #ifndef CONFIG_PREEMPT_RT
>  static inline void netdev_xmit_set_more(bool more)
>  {
> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index c609cafc7a14..91d5918a67ab 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -601,6 +601,15 @@ struct xsk_tx_metadata_compl {
>  	__u64 *tx_timestamp;
>  };
>  
> +/* Added together must be <= 64 */
> +#define SWTSTAMP_CYCLES_BITS 60
> +#define SWTSTAMP_CSID_BITS 4
> +
> +struct skb_swtstamp {
> +	u64 cycles	: SWTSTAMP_CYCLES_BITS;
> +	u64 cs_id	: SWTSTAMP_CSID_BITS;
> +};
> +
>  /* This data is invariant across clones and lives at
>   * the end of the header data, ie. at skb->end.
>   */
> @@ -888,6 +897,7 @@ enum skb_tstamp_type {
>   *	@network_header: Network layer header
>   *	@mac_header: Link layer header
>   *	@kcov_handle: KCOV remote handle for remote coverage collection
> + *	@swtstamp: clocksource counter and ID captured at RX, zero if not captured
>   *	@tail: Tail pointer
>   *	@end: End pointer
>   *	@head: Head of buffer
> @@ -1100,6 +1110,8 @@ struct sk_buff {
>  
>  	); /* end headers group */
>  
> +	/* Zeroed by skbuff_clear(), so it must stay before @tail. */
> +	struct skb_swtstamp	swtstamp;
>  	u16			alloc_cpu;
>  

We cannot expand sk_buff itself.

There are other ways of sending data along, such as skb extensions.
Not saying that that is the preferred option, just an example.

Or, use skb->tstamp and the remaining bit in skb->tstamp_type to
denote this cycle mode.

Similar to how commit 97dc7cd92ac6 ("ptp: Support late timestamp
determination") added a union  in struct skb_shared_hwtstamps.
