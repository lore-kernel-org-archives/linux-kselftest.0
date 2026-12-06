Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571777;
	b=ud1i42W7jKdLzwwnS2CuHB5OGVLIthiQzfzLEbu3dgsFSEL5nACHCqpPFJXcodAd3RRI
	 Q5mBL17p7n4X+YvArSmx2Xvpg+NLP6Z/jryaQrtYz1dy14zQGtaljYSxqLHg+qvUi6c66
	 FCxk/BuQtaG2/pn3zmVMWyyBb4OV13yvEG852roAiIgUkatZxUy023ur4EO17Pmyn9Kp+
	 rkpIFj8VOY9KZL1kA4CEmrqC1L0Lw0Na5yb0+ImtxgvqgswJJdJaysLsP0KV0V4vSzOWp
	 c+4kKhKCRz3HchWMKEvj/0qhoUbm5X2Kd9QZ0f+WkrxwKG9idh2RV6MG/KWdosfOhyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RHLhyR5OZidlIgARCSrDzATiZilOfOMYr1bFaODhGwY=;
	b=Jwu4EqwG3lTRa7BhCypJ3863itNUHxoz1O4lwbm+Z+mwlALywXpsCzPKpo4uYv+mM97o
	 t9sFlNmZJnLILJue65g5RIOslrITzoOF65WrSsF6Hnma0QIbBXbtMv+nzMgkMh0H0UwsG
	 7MuXo5ww/qOBoYOnrTBla74XR9PmHEn0P8s6ZidKnWk0CFyW3jG3p763W4QSQo0zu9/2B
	 CWKo6jT2iI4HbLXThU0D24ClB4uJImN8ncXRPIxDLxCfShbGjwVGftxQkV6Ok6BBbkkmq
	 PZ3IQbi3wGxaUww2tE/SKHPy6rb178gzdUqNIgeEK2eDfEtkluoNA5tCO/DFOZIyH3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivVdfe5A;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD6B606A322
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 15:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD6B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivVdfe5A
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a358881793so1383702f8f.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 07:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796571776; x=1797176576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RHLhyR5OZidlIgARCSrDzATiZilOfOMYr1bFaODhGwY=;
        b=ivVdfe5AQtbYSGUbBvPSSq/KxwCmlrjaxqKoS4WPA6K+9Vat8+PEwSo3OLDuUtzl1s
         3IsKxlXFR3otIPdlynKtlA0as0PS9+FpUTBKJFnn8O4PIeX60dJg3zSLPJD94VDOCgyQ
         2jpfOpQ2/9pJgogQwTvhba6I4WLVZNiocOfY328+pU2vNH918I4ib3O5IUBF4oMi/hi6
         P07kQBhJm9etIU4JxvIeIulrbK5BgYfQjopT5D5xlTSCwjt7WJAp+a2qjxrx1mrlpJTA
         mqR7EoEnsA4C9+AiYfxUSDGy1OjdHeyjqLixOaVcnOwxWc4zmN/SbwF9a2X3r5twDK8l
         syaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571776; x=1797176576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHLhyR5OZidlIgARCSrDzATiZilOfOMYr1bFaODhGwY=;
        b=J/4oMmbY80NgR379F+4Tdka0baLKA9aFzQsFq9bSwXkAwN78VEfsD8jlRG3Ij+7SFH
         lp1U98/EbEPlFcTZnFBeaJP1DW/RG5LkyE4JuCObGRQYKFtm8uD7hGeHXLJKsG8s4/xt
         0MS6TqjSHQTzK3E6zwFq8bmNkqQnkZIpZr0YnYx+SOVrCVaCXrkMCTaGZ7de04ebIt0Z
         pfFxJsJmKiuWKENbiMcGPuoIdzkekKVEosN2jGejAAWgaDCmuNRuDFeQk4JUCVy8lNm9
         NFl0w5h6qMChT2e9Rj9XF731VjbzzlEcdR9der/mf3L8VTUSUDuE3Vi8GVpx5DnFdLQC
         PnhA==
X-Forwarded-Encrypted: i=1; AL+hErF8dw6auPIFYGGt2layz3rFFHzPNTwZrCFYsXrxBj5xgvSsFi5H3qHzrOTbffeB66Xg4feGrNCRO3xQfO8cWSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp77BdqgJFTmPpGA7wbnmYBSDF64RaXHzmtK6JHHl45jHu3+tY
	40Peh+8uB47RMFY+4+tiq+KPEZclK6sLu0UfkSB+39OpEy9kVtroMdGr
X-Gm-Gg: AZFdTZcF280oyGtVPV9Tbq/e4erICeRGAkIWhqB2Xzp0YEB2p2Imen3N6GoqkU1D1ZC
	CukvJMCrHP5Ycul8aV2p5mXwfC7K3sw7ZbiiPGamowMZAf08cYwRTQkQF+vtbL5j8wXazlCMI80
	tHo3fqgx2HgP94lA3tCyeT2Npkd++WkbYOwxGmuANPtOt/awEkRy5NKOAy7yD7NOPXjzvjq94kC
	HKrSpbDQpkiymEEo/1+UmMXryScjn9FjmgSNfzaky5ov8l027m3jT0B5zsYbix4v22cYbw2TeAP
	TZ9Cahgfi00GUR9ASTQrTIr+32X10tkMVvxGTn6XtiZRegDlMogsO9uT6b6bLJ+nT044fWqDqMJ
	1kaRsJ0V4GKXdo2kAyOG7PzAJCe3H426EaNqUn/NAyk6cN9Yzhz0MVqh/rIcZOOm6Qzn3YM2k0X
	rOc+KUs0gYRuqrE/00r1fC+BH1yUJN/7InbucRdEWd6BeffiBWK/hSuMU2nU+FFOu8HuvIZVr5v
	7GimdtCVqlb/5NzdanPsxGomNo/iP3HMiI+g8hvQCLGPgej90mzZJOQWxvDnegqhDTmFmw/UeMo
	cyvd3WTUipp6N9oSzc7GSbahh9gx3ItdCXa/dzu3yZhA7Em9JrhBNYOXZufsR+hzGAgUetzlnV3
	FKRSjxAX6/xPP/2T89tgG
X-Received: by 2002:a05:6000:18a4:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4d1ecced498mr15892358f8f.53.1796571775580;
        Sun, 06 Dec 2026 07:42:55 -0800 (PST)
Received: from ?IPV6:2a0d:e487:419d:c934:db1f:58a0:980:8f76? ([2a0d:e487:419d:c934:db1f:58a0:980:8f76])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm18256768f8f.52.2026.12.06.07.42.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 07:42:55 -0800 (PST)
Message-ID: <4af6f568-77b5-4c6d-9189-c20871bcaf58@gmail.com>
Date: Sun, 6 Dec 2026 16:42:52 +0100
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
Subject: Re: [libc-coord] [PATCH v9 04/14] futex: Introduce
 futex_get_robust_lists() and futex_sched_data::robust_lists
To: libc-coord@lists.openwall.com, =?UTF-8?Q?Andr=C3=A9_Almeida?=
 <andrealmeid@igalia.com>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Darren Hart <dvhart@infradead.org>,
 Davidlohr Bueso <dave@stgolabs.net>, Arnd Bergmann <arnd@arndb.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>,
 Florian Weimer <fweimer@redhat.com>, Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-dev@igalia.com
References: <20261204-tonyk-robust_futex-v9-0-743d68d488b5@igalia.com>
 <20261204-tonyk-robust_futex-v9-4-743d68d488b5@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261204-tonyk-robust_futex-v9-4-743d68d488b5@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/4/26 5:15 PM, André Almeida wrote:
> Add a new field robust_lists to struct futex_sched_data. This field stores
> a pointer to an array of robust list head pointers, to support multi-lists
> per task.
> 
> Create futex_get_robust_lists() to get the robust_lists pointer. If the
> list is not yet allocated, try to allocate it. The caller is responsible
> for checking if the allocation failed and if it's a NULL pointer.
> Allocation is race free giving that this is a per-task data, allocated from

given that :)

> syscall context.
> 
> futex_sched_data::robust_lists has two reserved indexes:
> `FUTEX_ROBUST_LIST2_NATIVE_IDX` to store the robust list head pointer for
> the current syscall set_robust_list() and `FUTEX_ROBUST_LIST2_COMPAT_IDX`
> for the compat entry point head pointer. Those elements will be used to
> replace futex_sched_data::{robust_list, robust_list32}.
> 
> futex_sched_data::robust_lists will be freed in a following commit.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   include/linux/futex.h       |  1 +
>   include/linux/futex_types.h |  2 ++
>   kernel/futex/core.c         | 12 ++++++++++++
>   kernel/futex/futex.h        |  8 ++++++++
>   4 files changed, 23 insertions(+)
> 
> [...]
> 
> diff --git a/kernel/futex/core.c b/kernel/futex/core.c
> index bcfa59168911..dc5b6379060e 100644
> --- a/kernel/futex/core.c
> +++ b/kernel/futex/core.c
> @@ -1124,6 +1124,18 @@ static int handle_futex_death(u32 __user *uaddr, struct task_struct *curr,
>   	return 0;
>   }
>   
> +uintptr_t *futex_get_robust_lists(void)
> +{
> +	uintptr_t *rl = current->futex.robust_lists;
> +
> +	if (!rl) {
> +		rl = kcalloc(FUTEX_ROBUST_LIST2_MAX_IDX, sizeof(*rl), GFP_KERNEL);
> +		current->futex.robust_lists = rl;

Weak-ordering architectures like AArch64 or POWER (from another CPU's 
get_robust_list, starting on patch 6) can see this pointer before the 
zeroing stores, so thus can leak the stale heap contents (from before 
kcalloc's stores) straight to userspace.


> +	}
> +
> +	return rl;
> +}
> +
>   /*
>    * Fetch a robust-list pointer. Bit 0 signals PI futexes:
>    */
> 
> [...]
