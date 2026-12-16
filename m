Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797382287;
	b=cXbCoiHAZIqXzCYUJEVDIkayf27Pcy86tY5FLF4CQqWHYvZaGOCDu5aKXpEWAi/7tU7g
	 H+LxBpyhX4T9QSJfJDipYmF7cTEFy60dj/USN4736gehJGIQZyok+hU3XMTp6WnWCS4EC
	 tYUSyWOER5PpsH8JFsvMWeRJwjGpJpI0CfxCATBxvqWthNMQmKmyhyT2GJg+ROTK9CQQf
	 MGiicpXmDcjXnH/3kUVPfvk497sisd1M2munQel03YM5nVM0JNt/MAd7rWbBA/+fAoH7p
	 iJ+tXTW4LvxdcGqMhkTlidrlBgsqEW54wKQcG3RKO9CLAUUvo/6p4oq1o3aPNU7w4GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B7q93dmkVVgW4V50PCqmT/7BZTA7jY9JbRXxfH9YyRQ=;
	b=OnHxE7Py5JQCBW7fVJCzE3miU8b4OobUt2iTKVqXSfKnApwKnBIjq4PholPeufQnFdKW
	 tQied0ZoTAgS9ckLvg+jgScN2T25HFH7AWLsfJojedPJjw8gvOw6vZ968KSks9SSd2kId
	 wzx+/Wb3u5kT5Qs+oUmB/1wMXw0ETuGWrKMiDpSwaUlZ5h7W1tiRABZZMnt3JrVPxKrDj
	 DQX6vyd//oJHaCPoQXm9OrbObyGKj4q1nmXJPUdod/gIQFbb3WGqZHEukhm8lzYEfURBR
	 qM4bdI4wyKCeuG+hkjFnE23gpJnfJVbJR2GvP6btKdREBHuuqGmH9js6nCth/cm+cwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpjJUQw2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E444606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 00:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E444606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpjJUQw2
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-563a0462094so878877b6e.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 16:51:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797382286; cv=none;
        d=google.com; s=arc-20260327;
        b=Ey483P7P4vMI9J/PFqGfY4Vj0X39kaIF+zmQg9etWZpdc1Fcck3Jva4e/w5xrT6bfp
         vxL/vd1GeyHf15jNmJSEdfbEIc5JOlGX0tvtdG/V+hIBhyknB8gnd/Gr1FKAZfII7VAW
         dRsTFTRspCIi6LM6wZFeb1wyqWoqRqbFWdhrCqKrCeJ9JrY+5k/7lrzQ7XrgPRemQAKs
         M3/6sZRW7LDdo9ScfLBOBGojsE1JvNplJSW2c0t1MSTZExBCtqZqVlOWiGXxMWl4+lFB
         DHgewN/IEAxoGs+zHtdoTtG5Sf91OCkK1aT0EhjioXCchGU8rjzBd2EgSyqH+9w4ocex
         AIhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B7q93dmkVVgW4V50PCqmT/7BZTA7jY9JbRXxfH9YyRQ=;
        fh=zI9EBMYzwCMYyHHx17AIadcDU40zyJmCE2TvEPeiQHA=;
        b=HhOZJOXualv+uC56qrtaOHC7DP76b95JotiBAWI5tj1QMdqJmoDnZ6pMzsoAHOnvdn
         Wil4aRtOOvS29toN+1voXqTi1l+0sMtUwkWtUNUUzrzs3I7pSIO7+ybdZJdnThI2QMET
         5TQ59c2/LW7RhDW7OsjP/50smFm25xffOV6e299IpkmfskKRJrWIr7U+xLiuF+w0Qy5z
         /8qnxb0IFE9MCwO2oRo1kZzBOlcysYpUMuSjLTgmEfyjN8joPjYQBJK+WPKaLH0AKptG
         BmJWup/PumhM204mqBFMmUSm2J8QzCLyNadvB4D3AcPxLDJ+A/37ZhRXLGpxGehLhnXy
         o04w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382286; x=1797987086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B7q93dmkVVgW4V50PCqmT/7BZTA7jY9JbRXxfH9YyRQ=;
        b=DpjJUQw2/tSXJ9Z8yFx9qRk04G5Tc3wh+gZFx17MAmu7aWahHsfnZa1T4rpiAoQdbI
         bn4j63FvNzEgeg9dBvmemwxGFBlgi87V8StW8t7647UQyGa1KeJDaV6uFMbz3ozWqdvf
         VC7v6B7b+USua9QdwKCNu4fxoRcHb9OcZZ/4yk344FqmRh9wANZFhZ9vX08cyXDId+no
         iVnInZ+GrK278xoCt7oYOblmuK71u6avDQlUHRlg4XP8i6W2xzx/Ybve8Ppa9J2S6dV0
         /hw00qpp++fq8M64uQS/w1sXlkvVfKtvIkKfxEUbGehYksBKGMFp0nDGJRAsAszK0Wx2
         55CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382286; x=1797987086;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B7q93dmkVVgW4V50PCqmT/7BZTA7jY9JbRXxfH9YyRQ=;
        b=eqJhlZGqmuR/FnWC9wvbd2pnkWBdM801KkxAqW9A1N2o3qSNzijcF13peUrngnf78m
         vq5z+E4vhF+uxqCeG9DdQVYa34iEtu0UqzSipCw6IMtvqeYFexI5D3zyC5EvwmE6stxe
         zOVsGyLCQX6JonISjPndNjorKR0YtMnMtpChvjQt6DCHggFs54XqcktAcSRxtZt0Hj9s
         bTNSDHOqWC0s6xvquYI+wRWQeb3UVtj15L7VB9Tqkl84Zmo0fV3B0eZFtYUeXjWABzPw
         ZDlKSqV/sQOxTBNsk/xLKS6g9yn//P/qaPkhy6DR0MYz+oK4vHrtrxwdl+uA3eXZbL4K
         55DQ==
X-Forwarded-Encrypted: i=1; AL+hErFtu/nupQ+4i6Quq6oDc5YHNunndPFuzEl2h2SnwqcjJltUNSAYqzzT2d1pKbUNb3ghzT2EQapAhLGZR6F5OFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjYs5BZ+T+VX/Ht8hTP8cdMHtUJ/c+onnw/B9YjIK0YsRXLFIj
	pOTDaQFEBdVhrp9hnDV8q6J2dq84VEhIXkbCKNsz5Cnm0LHOFqILwQcaUyi+Oo2H1HGI8SI1NlI
	UVBzgxkskDImh3QOFavuC5stYA0rMKPE=
X-Gm-Gg: AZFdTZf0IIagyuMeSZoQGZb6WCjspK/WPE2MV6DJ59g1JN77G7y9/aSXPo0gyjJkRk8
	7EPITxa8mo3KYBfgFk2MkQY9c+FHNnhNbFYx8Ta9Q1VjJt++dsNpb9sBRGODK/3T7b0Ejz/1s5U
	34DxRMCYboSUlNt/YH/NafhjgsiaxcPxbCTttPFIhjvB799o92MM8jk33Ve6AN036HNB6gyBYgy
	r5HEvHHBhjp4zE9nCOsNPUzvbJxP6lxUOr5UnKa0/vzHnkfwjY5KxsOwXv/R9guSTEtjORMcXXG
	8tWaeqxW6dT3VmKLmThP+/DMhvoOXXvotHVCGDaQ7BQVZPc6V1kGuorFM/UtAdv3tnT9MrCSIUS
	dFQfujIQ6k9p2l0OsH7FLi7dmbz+upXs11UxSdler5S/kqBMhx6e8vucIJtpI7Vg1HdHhVO4cG6
	aAOM4Ftsiwtkim8HMHOjOUmpfVwVQXhOJdw/oku1v4sV135LXVGyxu9iqp4ZQ2qM3VQ/j0GOgei
	r54O7gK3XIa2Detmsrd8Cew
X-Received: by 2002:a05:6808:c210:b0:53b:87e5:8c9b with SMTP id
 5614622812f47-581f1fc9c7fmr1602584b6e.61.1797382286194; Tue, 15 Dec 2026
 16:51:26 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209044821.1293652-1-tom.leiming@gmail.com>
In-Reply-To: <20261209044821.1293652-1-tom.leiming@gmail.com>
From: Ming Lei <tom.leiming@gmail.com>
Date: Wed, 16 Dec 2026 01:51:20 +0100
X-Gm-Features: Aa3M54ouGcYak3W4IhxWKIGE_Q2BVNZm2_Jd_P9eSXzWX1bnWh2pwPlUaVq7D40
Message-ID: <CACVXFVOuOu7WaqM9E8Ls9gKOLunKYvV=kysoRpQjb-kaa06a0w@mail.gmail.com>
Subject: Re: [PATCH V2 0/4] ublk: support logical block size bigger than PAGE_SIZE
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Caleb Sander Mateos <csander@purestorage.com>, 
	Yoav Cohen <yoav@nvidia.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:48=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> From: Ming Lei <ming.lei@clyso.com>
>
> Hi Jens,
>
> The block layer has supported logical block size bigger than PAGE_SIZE
> since v6.15, up to 64K if the kernel is built with transparent hugepage,
> but ublk still rejects logical_bs_shift > PAGE_SHIFT.
>
> Patches 1-2 are Yoav's "ublk: honor rq_affinity on request completion"
> V4[1], which takes feature bit 21 and hasn't landed yet. They are
> included here so that both feature flags are allocated in order. Patch 1
> is rebased over the short completion fixes and the quiesce cancel
> change, without any change to the lines it adds or removes.
>
> Patch 3 follows the block layer limit, makes sure that max_sectors
> covers both one page and one logical block, and adds the read-only
> feature flag UBLK_F_LARGE_BLOCK_SIZE so that userspace can tell if the
> limit is followed before setting parameters.
>
> Patch 4 covers the logical block size limits in the SET_PARAMS selftest,
> and teaches 'kublk features' about the new flag.
>
> The series is on top of "ublk: fix completion of short READ/WRITE" V4.
>
> V2:
>         - include Yoav's rq_affinity patches and move
>           UBLK_F_LARGE_BLOCK_SIZE to bit 22, since bit 21 is used by
>           UBLK_F_SUPPORT_RQ_AFFINITY (Caleb Sander Mateos)
>         - fold the two max_sectors checks into one in patch 3 (Caleb
>           Sander Mateos). The PAGE_SECTORS floor can't be dropped:
>           logical_bs_shift may be as small as 9, and then max_sectors
>           less than PAGE_SECTORS triggers the WARN_ON_ONCE() on
>           max_hw_sectors in blk_validate_limits()
>         - cover max_sectors smaller than one page in patch 4

Hello Jens,

Can you merge this patchset if you are fine?

Thanks,
Ming
