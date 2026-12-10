Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908265;
	b=11rtybPJu25RNEkHQxrO+EwS4W1SPQEhFiCAgJZ5/tNL1gd6xfbFmBo0+FrosrFUI6Kp
	 HWJ4KTHUZdkoUeSZ1QFXP78Ge/y4jCt5q84iKRJWPHXHO0uRtSqTwUje5Dyyy73vGJmii
	 IeMOueG4V/3bubrt037sTo3tQdKBt2yRKChKypeg98CyvzusOlrbs6vahySdwiOrc7RCN
	 WDPzqY2lwMxYX0fF4SPQSoKUCUAOO8oI4xqvxl075/fgDNxopXVXEwB3wIbrr0n+f5TXR
	 t5mQtuwchdXjSax5c4n8Devn1LANRrDS2DfQhT1r/FapJ4g7x3KvMdn+tvgwAtkUDyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908265;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xV61ugOtqrs2sETfmrQO/W6IL3Ec4/WctUoNzQ0Rsyk=;
	b=TlIpUQVxU1BPKSSv30yJ369tRRnVDKYO5pJeKNPSGtQ6KjZJQVGj62yig483Rig/fAAv
	 N4zVDWUcjOvvIQucjZ3H5efl9l6v0Pw3DHhyGv8KBLRpZrFuj20Z/YlR19oyxQ76BGh9o
	 KsfoIR/rafNmr2ZOLU5a/qMPZqYOLl/9I3/Iu/ytoUL1DBQjN9whwMSuOhS8kuQ5jt1mm
	 71UpfvTTeeituAXFJMWrCeRv34O0HvGWYAmgawh5mmUATe8XlJjEPAroQw0crovQUAn9A
	 SI70qlgSw5tBgQtGyHmUWCHXSdi/dVnzslt7UGfd9waloclqX0GG9CYYkbFy0fffEuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KqypTjrY;
	arc=none smtp.remote-ip=91.218.175.17
Received: from mta0.migadu.com (out-17.mta0.migadu.com [91.218.175.17])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF6D606A68C
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 13:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF6D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KqypTjrY
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SZrN+sGT+mDO2/Dxm4K/GYwNJq8fIpWpwkVK/Zp6dKs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796908263; v=1; x=1797513063;
 b=KqypTjrYdSmwsRCZN1YJJCgH/iOANY5AWuV9GKXnZYVUItNVfIU93MbjY3UnIqBB/7yxjkub
 M4XJiKZWWcRSql6EpjEMjRiP1w321rGxzidWF5TZNXukgbOx0OdjBKblpZlXFsx9+t2cTtTBUvO
 Ig0tVSlVYB8EHljJOr3iIljU=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ad28f2cf6ae34746;
	Thu, 10 Dec 2026 13:11:02 +0000
X-Mizu-Trace-ID: ad28f2cf6ae34746
X-Migadu-Flow: FLOW_OUT
Message-ID: <96815dd4-0825-4d0f-a737-e1cee717e0d7@linux.dev>
Date: Thu, 10 Dec 2026 13:10:59 +0000
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC net-next 1/3] ptp: add shared-memory mmap for physical PHC
To: Zxyan Zhu <zxyan0222@gmail.com>,
 Richard Cochran <richardcochran@gmail.com>, Thomas Gleixner
 <tglx@kernel.org>, John Stultz <jstultz@google.com>,
 Jonathan Corbet <corbet@lwn.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Russell King <rmk+kernel@armlinux.org.uk>,
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Huacai Chen <chenhuacai@kernel.org>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
 <20261210123421.2340826-2-zxyan0222@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261210123421.2340826-2-zxyan0222@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/12/2026 12:34, Zxyan Zhu wrote:

[...]

> +static void ptp_mmap_refresh(struct ptp_mmap *m)
> +{
> +	struct system_device_crosststamp xtstamp = { };
> +	struct phc_mmap_abi *abi = m->abi;
> +	struct timespec64 ts;
> +	u32 seq;
> +	int ret;
> +
> +	if (!abi || !m->ptp->info->getcrosststamp)
> +		return;
> +
> +	ret = m->ptp->info->getcrosststamp(m->ptp->info, &xtstamp);
> +	if (ret) {
> +		WRITE_ONCE(abi->clock_status, PHC_MMAP_STATUS_UNKNOWN);
> +		return;
> +	}
> +
> +	ts = ktime_to_timespec64(xtstamp.device);
> +
> +	/* seqlock write: even -> odd (update in progress) -> even */
> +	seq = le32_to_cpu(READ_ONCE(abi->seq_count)) + 1;

there is seqlock_t backed by any locking primitive, TAL on it

> +	WRITE_ONCE(abi->seq_count, cpu_to_le32(seq));
> +	smp_wmb();	/* publish seq_count before the data below */
> +
> +	WRITE_ONCE(abi->counter_value, cpu_to_le64(xtstamp.sys_counter.cycles));
> +	WRITE_ONCE(abi->time_sec, cpu_to_le64(ts.tv_sec));
> +	WRITE_ONCE(abi->time_frac_sec,
> +		   cpu_to_le64(mul_u64_u64_div_u64(ts.tv_nsec, 1ULL << 63,
> +						   NSEC_PER_SEC) << 1));
> +	WRITE_ONCE(abi->clock_status, PHC_MMAP_STATUS_SYNCHRONIZED);
> +	smp_wmb();	/* publish the data before clearing seq_count */
> +	WRITE_ONCE(abi->seq_count, cpu_to_le32(seq + 1));
> +}
> +
> +static enum hrtimer_restart ptp_mmap_tick(struct hrtimer *t)
> +{
> +	struct ptp_mmap *m = container_of(t, struct ptp_mmap, timer);
> +
> +	ptp_mmap_refresh(m);
> +	hrtimer_forward_now(t, ms_to_ktime(ptp_mmap_period_ms));
> +
> +	return HRTIMER_RESTART;
> +}
> +
