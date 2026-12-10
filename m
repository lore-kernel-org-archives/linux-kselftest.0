Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933822;
	b=ku+X6WESkfovCoon0P5GBUdHz/E6iNZH7xyR8LVRbJ1ABg/azRY0ouzNSJ8XICygQoIU
	 6byUGDmDfHpf4hHz2PuRNvMVn9kNAPXRMwJt6vyR87oCRAy6KVU2lqmbn3MCF57PXjVfS
	 gOASIQXyzP7YVtvVlxKoCcsi51FdO6fySCeFunFVru/6HBreixnnHcqJ76Sd4g98bqy6t
	 ulix8KpkTaYlLsY4G/rEn+13nDDX/+IVJyc413V9HnyJ2P/k+bO1UxGgJ0DDx80+6hbMZ
	 IuDdvxy+QiBZRCjqdasAf0nrNXBttgCd3wrbZLeJ349tc9pDuiiZxZDdsAZImpKeXWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=m5n9sHS2TbREDQp2aqmduLEAQvNoIFzQBNmqTXLls3k=;
	b=iE2PLW3Ck9Xbks38HUS0+Lto66G/x1CR+mJN9rRJXKqeltdhSzcWkkcbP+0Cqr7pFS10
	 Yq3vkF5b0jcLPy8NrEhzCHgWGEb+vfEmdX8FAkZQC91q3yp5ZcFdXa/mJyOl0/c4ksMnC
	 xV/1zJ/g2rUo69dGCShigKYaU/NamLrof09Bfkr5h1M6GVoC2KfZh+v7+PnNWQnkI6OKz
	 14w6oz4jt+PPasA+6s6quvy0DfAqvybBgjar+IlqkPkfb5Ne0IQx/PluT92Q8wwYytCzJ
	 QCbT18jk0oIxsADTHcgz3/5UIB++0XHqpPsZUFiWGjaCjqYrB3ZS3zrTQiGzsD0vERA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Llk7IFWR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE73606A31A;
	Thu, 10 Dec 2026 20:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Llk7IFWR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDF7F1F0092B;
	Thu, 10 Dec 2026 20:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933821;
	bh=m5n9sHS2TbREDQp2aqmduLEAQvNoIFzQBNmqTXLls3k=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Llk7IFWR9AeqrW+3UFUuM+hFjGMzsJuEvgAMY/jaJTRgsDZ/XkXfNZGBPtzmwmVAp
	 SWXjMppwO8fbII9rvluiPdQnM8deS9jG7SDytv9bZEFrLE2oxI/iBWMz7jmOnE1Ryw
	 sK2kLsfIyeyyxyf1Ekh4KIVh8OzlwJ8ieAFFqQn7i3dC33ekVTkajAwqbRZttwTY/q
	 eTg4+4yRDaOr6KYPBNNSCkY7td7J7XAMp4oI+M9/nJGKwhSOroNWDp8P0B/EKSlaQF
	 n1ArVdy/oWLWOxs7Vaxr0WLgvSPBdfAny/CgNwh3Ppv+q00LZ3XjB+BTMD6TYcI3pk
	 yM89BxAoALNqw==
From: Thomas Gleixner <tglx@kernel.org>
To: Zxyan Zhu <zxyan0222@gmail.com>, Richard Cochran
 <richardcochran@gmail.com>, John Stultz <jstultz@google.com>, Jonathan
 Corbet <corbet@lwn.net>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Maxime
 Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Stephen
 Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, Maxime
 Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Russell King <rmk+kernel@armlinux.org.uk>,
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, Huacai Chen
 <chenhuacai@kernel.org>, Zxyan Zhu <zxyan0222@gmail.com>
Subject: Re: [RFC net-next 1/3] ptp: add shared-memory mmap for physical PHC
In-Reply-To: <20261210123421.2340826-2-zxyan0222@gmail.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
 <20261210123421.2340826-2-zxyan0222@gmail.com>
Date: Thu, 10 Dec 2026 21:16:58 +0100
Message-ID: <87mrqchow5.ffs@fw13>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 10 2026 at 20:34, Zxyan Zhu wrote:

> Add a generic PTP-core facility that exposes a per-PHC read-only
> miscdevice (/dev/ptp_mmapN) carrying a phc_mmap_abi page, refreshed
> periodically via the clock's cross-timestamp callback.  Userspace maps
> the page once and reads the PHC time without a system call,
> interpolating the last refreshed counter/time pair via the system
> counter (cntvct_el0 on arm64, TSC on x86).

This explains WHAT the patch is doing but lacks an explanation for the WHY.

>  drivers/ptp/Makefile             |   2 +-
>  drivers/ptp/ptp_clock.c          |   9 +
>  drivers/ptp/ptp_mmap.c           | 317 +++++++++++++++++++++++++++++++
>  drivers/ptp/ptp_mmap.h           |  18 ++
>  drivers/ptp/ptp_private.h        |   3 +
>  include/linux/ptp_clock_kernel.h |   5 +
>  include/linux/timekeeping.h      |  17 ++
>  include/uapi/linux/phc_mmap.h    |  32 ++++
>  kernel/time/timekeeping.c        |   2 +

This is not how it works. If you need extensions in the timekeeping
code then they want to be in a seperate patch with a proper explanation
why they are required.

> diff --git a/include/linux/timekeeping.h b/include/linux/timekeeping.h
> index efa9442aaeef..90c920c0ce77 100644
> --- a/include/linux/timekeeping.h
> +++ b/include/linux/timekeeping.h
> @@ -288,6 +288,8 @@ static inline bool __must_check ktime_get_aux_ts64(clockid_t id, struct timespec
>   * @cs_id:		Clocksource ID
>   * @hw_csid:		Clocksource ID of the underlying hardware counter for derived
>   *			clocksources which implement the read_snapshot() callback.
> + * @mult:		Cycle to nanosecond multiplier of the monotonic clocksource
> + * @shift:		Cycle to nanosecond divisor (power of two)

No. That's a kernel internal detail.

>   * @clock_was_set_seq:	The sequence number of clock-was-set events
>   * @cs_was_changed_seq:	The sequence number of clocksource change events
>   * @valid:		True if the snapshot is valid
> @@ -303,6 +305,8 @@ struct system_time_snapshot {
>  	ktime_t			monoraw;
>  	enum clocksource_ids	cs_id;
>  	enum clocksource_ids	hw_csid;
> +	u32			mult;
> +	u32			shift;
>  	u32			clock_was_set_seq;
>  	u8			cs_was_changed_seq;
>  	u8			valid;
> @@ -366,6 +370,19 @@ extern int get_device_system_crosststamp(
>   */
>  extern void ktime_get_snapshot_id(clockid_t clock_id, struct system_time_snapshot *systime_snapshot);
>  
> +/* Recover the frequency of the monotonic clocksource from its cycle-to-ns

This is not networking code. Use proper comments and not this network
abomination.

> + * factors, as returned in struct system_time_snapshot.  Returns 0 if it
> + * cannot be determined.
> + */
> +static inline u64 ktime_get_system_counter_freq_hz(u32 mult, u32 shift)
> +{
> +	if (!mult)
> +		return 0;
> +
> +	/* ns = cycles * mult >> shift  =>  freq = NSEC_PER_SEC * 2^shift / mult */
> +	return ((u64)NSEC_PER_SEC << shift) / mult;

That fails the link on 32bit machines.

But that aside. Why do you need this approximation to begin with?

A snapshot is consistent in itself and the only interesting piece of
information is the ratio between the snapshotted clocks.

Thanks,

        tglx

