Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796247745;
	b=2iqkL/pNoEuGwrL3k6ho3rZfZ64km+orILec0/25riZ0mdv/qFUdjbO5afM3AolsJM+B
	 Mi0cAaKZ23Y1naZYUYqBtAERC699aFbjPBE4Re8Yd7KzWlmWLMfQbKrjiSvhvSpeE9+Kc
	 JiV7MeqihUO/UBU2cWdDgaubSrvHxNIXgbJdk9vi+pso/2alYVLyCycA6BTnQeVY0maJZ
	 ko/pK3LZhmuQzpDzAv6WCQUHSZD0/aClPzXRCbtAH5ceRQ+ChnRkIUxW9psgzdezCAQUA
	 eAc/WmLhxKe5mcmPj3kldBQamuU9+Rve0i/ppl2QXk2V6/RxnXG+CS+LmhU8T6vQfIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eAxhS8w7PkcaE8R7J/JFK85gr47HyV9f6jWTPAQ14Xc=;
	b=cDo2AD+dquGWqQMcIMJscWrx610y6RpuCRGd4qjgh57fdauRwMZciJ74c53smAvSsVYA
	 roKxaXefobtEfM9Rdko2ObujxnpKk+jtMXrG8Mgzcjln7FBa7QBQozPJrJFd6NZjWaLZV
	 HGADAX/eTW6lqRTkNTzHA02dvucdoF9sD+APmEWWIL6aukLE+XUs8b2xnQDnGDn3oC6QB
	 dStXuspmvkai3sN18ffOsCCV5Byw3s8kA47oQbdsx9We1ANk3/6YMezyh5OX0ia5rMOUM
	 xi5KV0IFIkkW1gYSCnv7L1UbG13mWLu9RsPRXRxI7qLL9eBIbUxEqkyxkDM+ADVXGqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=joelfernandes.org;
	spf=pass smtp.mailfrom=joelfernandes.org;
	dkim=pass header.d=joelfernandes.org header.i=@joelfernandes.org header.a=rsa-sha256 header.s=google header.b=Q4XcUwQX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB6B606A32C
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 21:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB6B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joelfernandes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=joelfernandes.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=joelfernandes.org header.i=@joelfernandes.org header.a=rsa-sha256 header.s=google header.b=Q4XcUwQX
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so113401155e9.0
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 13:42:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796247744; cv=none;
        d=google.com; s=arc-20260327;
        b=UrGOMOZQ/PZLun9SQ1wKwJQEuex0U+/5g0o3yVEIM0UiXGKbIZBgH53q/1xtgPMYiZ
         PtgZsBpDhe2/wGvbpcOYZYUOOXqullhCP5T28o1nZiYMmI4yHBeDilT2OPdo09Uy0AtB
         2/XbXMGZMp7BvaqQLVfO7pCpXi741mc84t59QYWCBgFvshmyARI7BNWE/kzJohKtOaR9
         K/mh4Ipf5jXNydDJ6xY7+81+b1A0Y28AJcoKtsHP/nt9pryfKkxIC/Fh4vcIRz+D5zPH
         WlIhwz/KsVzfxxs5OEC3tXI9e8XNa6kSRSyzP3nT9aM1ncK6nYbS3RSJbaY1VAcG9pdu
         0QCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eAxhS8w7PkcaE8R7J/JFK85gr47HyV9f6jWTPAQ14Xc=;
        fh=nGfzSr+LvG/I3c3E4t2qdXkmlKM/m2zwn0flpuMv+Ek=;
        b=Kik7oCvqj6NZrIr8OIuQ+S4u5wwD6/Ed5hynGN51v5G1QwKo2lyu2najol3WhwrjRg
         /G+6hmGA0IV2qMqDD//Cmos7ygzTrrKIu/aI4HMaaeWZI+EbSAp6dZm+fqXBZOo1PgeM
         N3M+raHdDvFnHfm7rSw84fBCpiXm8IWbtXIZ8EGeP2frHRGp5jke2QC9bOKb5pUkkvZt
         EzeufFqXwMIFj47p0HqrV5NZX3E0DhYxBCSh3IIOR8SyiC+juN7jnnrLDuOZXPkt30dX
         XoGXIrXxHFiTR7y2sMYe/Hdcb3uTdI5LAYclL33lskzMhm+yjzl975eg7VDjAdz7eFEz
         9NOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=joelfernandes.org; s=google; t=1796247744; x=1796852544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eAxhS8w7PkcaE8R7J/JFK85gr47HyV9f6jWTPAQ14Xc=;
        b=Q4XcUwQXIJc8q+g9v6RiJBS+WaptVIgpaz4pOblxKj0owsCN8EffIxKl/cOgNcbq71
         KzIDYWCLr3NLyv371nYQhfAvy8GUV7eHcdMof83TzfCv9d++4KQ9stDVpKz3B+XU8J5Y
         YHArunELwept+a9PIpJJ+k0C/ooIi8ZKsYkMg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247744; x=1796852544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eAxhS8w7PkcaE8R7J/JFK85gr47HyV9f6jWTPAQ14Xc=;
        b=kx/Cjp5flePO3OL65qBd7Cs86ROa3jAPzTiGK4iWOAsPSVy7y9ZVn135e5A0zW+fXK
         BkEWXwcvN1f5jW/8uwIG9W2kbKj2kGU8rt3YQTnPUbSXwwDtlmUEHd+24Q0imDo9CdTu
         MFuxKbFTrLyraHqI65i9hdDVfIpoKYpCblwqKCDz51jav/DjRr36NNzJP6+ObzWhGkZD
         e4+t78p/aCShLZIIecRo5Cu3JT/EIi6yQuUmm4uPRvSuGnS7XU4h01axCNk/UnletH2m
         ClOgX62Ph0sb/TJUlV6GwgFkzt19N+OcXgw+yLcsZpdkxEHu2bbvnpBMWkWAs5O1N4eF
         F74g==
X-Forwarded-Encrypted: i=1; AL+hErG7I4h9MG5DUZxmxdAgDADR63622gO1tss0MTRCtYujf/WqU+5WIjvgDkTSPfQUFaJJdqxd1Pg/txxvPEqV2/o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/h7yUO+mYsDFV1xxX9H++02tEVBZEPbLrRCOZ+apzTtCoPvPK+
	eVoBWxtVqY7uNtxQuzhYpvrI2uLOTn1ZLNqh8c9rphkX9RKO4sbp9VFUix4oc9SjwSPBFS0bx0m
	ZM8MC9lyx+p6wiWawXX5hnYuHdVLweMZfutnZ0WMpHA==
X-Gm-Gg: AZFdTZfnfvrZo7NS1iZkTZX72yAWXpXdPutHR3jZiw/JzXaH4iGruH+r2/EQJwoQ0kT
	6XRRT+mE7P+oas4QPBSqaMOFZwZtF/HA4V4wvw/CZDFLnEj9QjVdFrR6iONiRndu539/7GylHmY
	nX8JeFeCg7QLlpdtpsAv6/yCmxG0bHuAHht7wjl+CSVu92bx/Oa4hPWAmNwFfQVnkflEsJyxSTK
	5fKkFqJLwOsJ+X60/ouRJ2hK2XPfUnDKhXZ3ngkguRiICjcBq7E2nw0WTfC1moRQYz6nRVtGqil
	09OO0eGd5QP/nYMTZtXLzMTgpEMhaypN5+yJkdFFvETZI8BM3X7a0vlgxSKPbYBku8oSNxEftOe
	YAkTdpAAE8vOzEmJONN2X0O9JlrfYCH4F2GiFQ7NDRu6lVEJ/O7EOpdOQxRYxDQ==
X-Received: by 2002:a05:600c:4f0f:b0:4bb:87f4:3674 with SMTP id
 5b1f17b1804b1-4bb8880ef40mr1044379185e9.15.1796247743777; Wed, 02 Dec 2026
 13:42:23 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202170448.2675647-1-jfern@kernel.org> <e01f5660-ce6c-4323-bdb9-3b124259dd3b@paulmck-laptop>
In-Reply-To: <e01f5660-ce6c-4323-bdb9-3b124259dd3b@paulmck-laptop>
From: Joel Fernandes <joel@joelfernandes.org>
Date: Wed, 2 Dec 2026 16:42:12 -0500
X-Gm-Features: Aa3M54r2RZ-T3p1T2_el74Xg8s97p0-kZikPhPGVvO9d69ZkCZsNQT7DYLZi1uU
Message-ID: <CAEXW_YT8HcDvxnWDh3z=8bWRPwmJU5NsjgWCkgeaQnXv_KeqaA@mail.gmail.com>
Subject: Re: [PATCH] rcutorture: Run TREE03 priority-boost and
 forward-progress tests separately
To: paulmck@kernel.org
Cc: Joel Fernandes <jfern@kernel.org>, linux-kernel@vger.kernel.org, 
	Josh Triplett <josh@joshtriplett.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Shuah Khan <shuah@kernel.org>, rcu@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:10=E2=80=AFPM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Wed, Dec 02, 2026 at 12:04:45PM -0500, Joel Fernandes wrote:
> > The priority-boost test holds a reader in an RCU read-side critical sec=
tion for
> > up to test_boost_reader_ms of CPU time, which can hold a grace period o=
pen for
> > seconds. This interferes with RCU's forward progress testing causing OO=
M
> > errors.
> >
> > This commit therefore runs TREE03 with only priority-boost testing by s=
etting
> > rcutorture.fwd_progress=3D0, and add TREE11, a copy of TREE03 with only
> > forward-progress testing, by setting rcutorture.test_boost=3D0.  Add TR=
EE11 to
> > CFLIST so that both are run by default.  This costs one additional scen=
ario
> > however it prevents modifying new and existing tests which lowers risk =
of test
> > regression.
> >
> > Signed-off-by: Joel Fernandes <jfern@kernel.org>
>
> Good as a workaround, and has the benefit of being simple enough for
> the upcoming merge window.
>
> Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
>

Thanks! Will carry for 7.5.
