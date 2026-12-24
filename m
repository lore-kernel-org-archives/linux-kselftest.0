Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114542;
	b=kfEJDpFAlt9Ho7rhucvBAKLINaqZcSjOxAijREBTs4nOO3mdff4GkWLgyQX2wlKnb7dg
	 +XrmpMjdimT26/vsliZEwZ5tS4v23iqmG7kEkkxNgUz0obIutgeSAefRqzyIzTWHQD7Dj
	 Gkmj61oQ+Vi+bgMml31V2NgcB3dg5z3TPs4ajPcJ7pVJoaDu7IXQQGG6qVv35YD4xGhpF
	 3WMDXjn4wH2pxmt+li02RrmwFXCuUHtWllUQqpVJhKLmOWeeybmL/M8NxYeSPw+1C5Xhl
	 k4Nr/xlCXRp671udOPA+Da5FLmt3ZWgxAxWZ9vpMFDkjke7nQIWO8lrn+mhUE/czN3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114542;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HML0CLlTN32TBvCTe75UFt2WS1+KDepYdOu+zwfF1/g=;
	b=DyLvU4/nI3ysl84MaZH+aU9lo2q+mMrGl0Nj0kYRorLmqjD1WvBl+Kl3Q0gFtEj7+Oyu
	 1CVqtrtuYYikSbF1HuKW4ZB8LNoo4ED50gXKCEJQgrSG8mF2nTHQvTz5cGPFa+A8GrOZL
	 TUF7Ko3q3Kkgi17OIEu1qklcKLVSd74khz1RHCiO3M3gnw5ZvstfgAEOpivcw//UC9qSC
	 NRng8Bi3vIXHhWdnTzAIqm/8H2GsT1T/TR+RXBbQBDARQgC36JYOP63H6v8qzoVOiRf8x
	 rkgdz96NdHbCvN2xniW/at0WAouWiNN3sEG3cjeqBVrHWrSs6uHL7kldwEw4T09dxFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIFnIY7c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C20D606A320;
	Thu, 24 Dec 2026 12:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIFnIY7c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD20A1F000D9;
	Thu, 24 Dec 2026 12:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114542;
	bh=HML0CLlTN32TBvCTe75UFt2WS1+KDepYdOu+zwfF1/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KIFnIY7c911NXwIcFe+4w/Bj4wkoxLIUpW5uFtfqhLuDLVy65sfa2ZRsCgDj+Rr7Z
	 R5Z8x1PkFirBfkez/1h0Gjp8VfZhmt8/ed8E7dCZfAqwxYpGNgrZAPj/9U4cfGv+Fu
	 wWrslnWVB7Gx6tFEU4MvX5S4mhvhH0H0zQhsHeqe/E4sAUcBoBSyM0zSl/Fwwf8U/w
	 WK9fh2ZWjrMqdAXfg9fTZYnfw0k+06ZslqCgN13cWH8/PEM91se9mVNPLuG6tK9XNX
	 tNKum7+cb5L4p/U3Ql1yyCt97vMk8YznxEvOXqiizcFu02MeLegAfkG0Kwyp6HA7wP
	 /t1gXWqHuANjQ==
Date: Thu, 24 Dec 2026 14:15:34 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ay0M5s-LZdaBjXSP@kernel.org>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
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
In-Reply-To: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>

Hi Chris,

On Sun, Dec 20, 2026 at 01:41:19PM -0800, Chris Down wrote:
> At Meta, we want to use live update to upgrade hypervisors in place and
> preserve service fd stores across systemctl kexec. Our kernel rollout
> stops automatically when host health checks fail, and it needs to stop
> if the new kernel can't give back state that a VMM or service handed
> over.
> 
> Today only the process that opens /dev/liveupdate learns whether the
> incoming sessions could be deserialised. Opening /dev/liveupdate to
> check would itself trigger deserialisation on the first open and can get
> in the way of the real restorer because the device is exclusive-open.
> The collector polls procfs and sysfs, so it needs a result it can read
> after the event.
> 
> Expose the incoming deserialisation state as
> /sys/kernel/liveupdate/incoming/state, so a collector can stop the
> rollout on state=failed.
> 
> LUO has no sysfs directory yet, so this adds /sys/kernel/liveupdate in
> its own file, luo_sysfs.c. incoming/ is a kobject of its own rather than
> an attribute group, so that the next patch can add directories below it.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  .../ABI/testing/sysfs-kernel-liveupdate       | 22 ++++++
>  MAINTAINERS                                   |  1 +
>  kernel/liveupdate/Makefile                    |  3 +-
>  kernel/liveupdate/luo_core.c                  |  2 +
>  kernel/liveupdate/luo_internal.h              | 24 +++++++
>  kernel/liveupdate/luo_session.c               |  3 +
>  kernel/liveupdate/luo_sysfs.c                 | 69 +++++++++++++++++++
>  7 files changed, 123 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
>  create mode 100644 kernel/liveupdate/luo_sysfs.c
> 
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index 6c034be2d390..964261c55975 100644
> --- a/kernel/liveupdate/luo_internal.h
> +++ b/kernel/liveupdate/luo_internal.h
> @@ -77,6 +77,30 @@ struct luo_session {
>  
>  extern struct rw_semaphore luo_register_rwlock;
>  
> +/**
> + * enum luo_incoming_state - Deserialization state of incoming sessions
> + * @LUO_INCOMING_NONE: No incoming sessions.
> + * @LUO_INCOMING_PENDING: Deserialization has not finished.
> + * @LUO_INCOMING_DESERIALIZED: Sessions are ready to retrieve.
> + * @LUO_INCOMING_FAILED: Deserialization failed.
> + */
> +enum luo_incoming_state {
> +	LUO_INCOMING_NONE,
> +	LUO_INCOMING_PENDING,
> +	LUO_INCOMING_DESERIALIZED,
> +	LUO_INCOMING_FAILED,
> +};
> +
> +/**
> + * struct luo_incoming_stats - Incoming session state
> + * @state: Deserialization state.
> + */
> +struct luo_incoming_stats {
> +	enum luo_incoming_state state;
> +};

Nit: in this patch the struct name reads a bit off :)
And even after the next patch actually adds stats, it's still somewhat
misleading because it mixes state and stats.

> +
> +extern struct luo_incoming_stats luo_incoming_stats;
> +
>  static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
>  {
>  	struct luo_session *session;

-- 
Sincerely yours,
Mike.
