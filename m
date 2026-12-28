Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798474082;
	b=fe760fFQRYXla8Lp3hoiYB07qYdd9rutXa1tGw0bEG1wYOF/+He9HuSK8g4mvi91X66A
	 OuLNVl4MRqjyt50NjKBaC4arbanN94nWpf/sSAJql8awFfcj0CSOSpvPfYaXAMJn2fMpp
	 z0qVlu0BQ29MMtR10AlmpipSBoRqg33+H+l++/41I+QjOU565MM2G1xSiXkKeIj0pd6o8
	 kKMjxnC0eKlDxcrDV25B5WZY3zyI/zA6YGXT2f5aVHideEgZmNyhyM9F06jCyDTbm7rSd
	 v5UieHLysNs339ALrIbKhMijV3PyHcNm7um7xc0odJBPkdicqjhJW0ivgoW5Shgn1lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=kmiNkh1H40bApaOqY461SXywRi9MnaLTRwZEW5IiZkk=;
	b=G2j8RJ+ChXhXRryycVXenq+5GaCefH176w4yrhvPSn70HlIyEJRRzKWcQR/h005mbLli
	 LB8rVI3ZnOOQ76hnXZtgwNBtsr0UUO0NeUxmkRXPydijulDmzjDFotFnWNLlmpDLifHms
	 vY5/YoAODyuHW5vdI0jfRTav1GfYGQRf14cdyx8WoG/7cpEM597LiRLe4unc3P5Y6CFqB
	 B1nLlAuZZcaqx5vGTSLk1JNgv4sC+WiBEEV6ILXVJm7UYUVQgTkgUQX2SapcKF9/J7ElZ
	 /hzR1e6MSd+/UjdNz+89YW5GsdYUVynVV7773+OEyTwuxcgzRBOiRRnN1Adg1Si8+hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q/dX/toz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFBB606A335
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 16:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AFBB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q/dX/toz
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-681fc99628bso3702140d50.1
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 08:08:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798474081; cv=none;
        d=google.com; s=arc-20260327;
        b=TXaI30nqVy2784OGyXiyQDSAHrQvm2wAeKbiCSeVZuQmi+h2aGK4TIqAcALCRZjlqU
         QcfP9t8CdodXQ3abA5ByJe4fioQS9bwEA6HKm16wcvEUmBY5KmsHHtG3ecx82MI0nK7h
         XUscqWrZlOGhkIVveKY6fylAbC1cgWR7fxFKYZe3Q7+ZHwGCitlOzJmL877wE45rLbk3
         cXCqwXazmKy7Mc+7LMyQgcL7ffj/1s0rjMM0P2xJBI8GjfGsJy4o7+7yLpIVj8NwbnFd
         Bkqo+fYkNyvUZAZFzRwdhga2e0aK6vrHDgaNoM7QXF24hcS//SFupOLpfhRS9ekKJCl0
         ESXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=kmiNkh1H40bApaOqY461SXywRi9MnaLTRwZEW5IiZkk=;
        fh=2j46pvY7ZN4/YAZY8TdgXCNE9Sb6FLqimR0azpzTX8c=;
        b=ns42D43tFVf5mciq87f0Gp+w4WLDimAs2/MYra2aH5bu9vMNfvS+yOQdN0TBi1WTd2
         TLB+s0o+xP+y8wYsN8VBsoAmXipXY+rVFtcdwZHYrYG4M+IXvYUYOnkXQeJnI25DvS5F
         O2JrW/Q6+aCI0D66naIdZkhdaSGLTXT8W9Ef+C9pjmVs9BvjCcw/AZ6RejQbfZxgdxZ9
         Bv0JW0l0QEbZcaANbzQUf/9aEBxJQ+6PQOpzSfmV23YgYt/MoK+ynKlfV4gKPhXJyJwo
         1TZdJSb3k6kUVfDW7nM4B3F4mkdz89Lkr6Yk6fhQCnkrNlZv526VYbrW8qaqlw3HfKLP
         vwSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798474081; x=1799078881; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kmiNkh1H40bApaOqY461SXywRi9MnaLTRwZEW5IiZkk=;
        b=Q/dX/toz2TAy9AtPxEGGhiuBR1ZKujlrkLhJiaTiV3RRstO3zrC8CEJM1RqJanA5tk
         dR7QyQBh2N1csdtMHrTx5urxmuab3rUIMZ4/dnN6ENXPOGaTAAySAv9k587I45LqH3WN
         7wMylWUaNOUCfP4ErL42IUDweL+MyyJoCt55qZD9jwzFE/7hM1ePDe7mCFqqUIFDKNNJ
         3/QSJnW1Ej5qrPtpIuk5F/E631W1ZcllBmugaJDpseokUTQceN0gYtP4mIV/v8NEdeot
         vCBquiCYYWmG5wKlAcn8A2qOfRWR9HNhnpb8VlBKzBYtMc1yMhe4XUjhwRCKyRG1Namn
         eWYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474081; x=1799078881;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kmiNkh1H40bApaOqY461SXywRi9MnaLTRwZEW5IiZkk=;
        b=rYw7m7FY/m7a0voPmYyDIo4Xqju/dAIuYwLOIhyi81u+t6V+rw0PBbPU+uBxQxiSAr
         eCiGa5myEFp/XaO3bZy8tQ788XbzrcCAyQ1VvEdjA5l89T+jJMw5dUPG9BaQCjCrpBpz
         3KiXOOfYwta1vLkfW75O4OuezNPaIrNCgNf9vns/dLLKG89DhOzPnusObkMCyso8jftc
         lyEPgq3/HQSyYp8cbv0u3mtRy5K4qd/TgPp67AGgH9POv/UyofF3RWC9Cano2tsiGGFy
         uHIdAKs4kZiyKdkR69H+BodQVMrEtogTBtuPysHJDoRNVpEvwd4DZj/8Gn0BbqGYW+tl
         CcWw==
X-Forwarded-Encrypted: i=1; AL+hErHvuhz6eEnLAwPUzdqil7Ir+j0AFh2wLfBSVYZmdtSl72v0AiwTraf17zTqNwYGNujsUZY7syL7/DdqgGKQg40=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpaLMjJvYSU9m2a1eKcTu5PlJCU3u2iPi3hhUlidDv6zNa3je4
	I+vU3q6UKMKMkVHIZ5mAqPop15p4OR747L6SIi8tk2inUDgLRpt15yNmFKONMj3/0L32jmENuy4
	lutdr2YefvrbAKIu/xstWmHHcFjPj868=
X-Gm-Gg: AZFdTZcUU1IFZeycEd3TnyVf5N4UPZpQvfaaQ47iJd83Pro92jdL2DZtvY7EtQW2IBy
	Jy+TiugykIfvKyZSUuEoa/Kja6yMrLZZDHzSWjP7STh6szS2IVJyZ2gQd68kh6n8DmvtuSYoIwy
	xsFRgggQmXIWIYlYE08ERWu4OKaoGA6Zbul04oC2RSGEQIhdusFgkcKqNNrp5pP/PjWkD/GaT0M
	rHYICglGegp0WWAUnTckJsjqWPy4V6mnRb3Ueh+QQRbpR+hT58VVppjeBf5O7effKbfuexhjqG+
	JUTlCqU8H2XnMqPUWusY8MkHKZPXrENfOT6A3lCA3KnzQ0ixCri2NLhWGj+51ha3az8S+lXieFa
	VTIwdpHV8B4oDY4HLid9Dhb24FFHTRKenc2xpDueUa4re4Djwe+JRSEuj89z3OjALMi7g3Pherx
	2FglpFxtrYMj/dqGDKMSdtPANwtVi+TRrs1IxfBu1l4x29S63znoSBlnJVKMaN1L5fYp9ETs0ih
	ywiuZFSiqDAidgE99pX1UlJMajL8yxewAaByw==
X-Received: by 2002:a05:690e:4008:b0:682:230e:4a72 with SMTP id
 956f58d0204a3-682230e543cmr5551831d50.46.1798474080997; Mon, 28 Dec 2026
 08:08:00 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 08:07:59 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 07:51:51 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 01:21:08 -0800
In-Reply-To: <azIdTM-2aZLPJJRw@fedora>
References: <20261225073156.968-1-goodmandqp@gmail.com> <azG8OiL4ZLm4ZtL3@fedora>
 <CABgadCtE=e8zyBrmR+kPamX=6h4eguf+dVCmm+qPBKrTJhTobA@mail.gmail.com> <azIdTM-2aZLPJJRw@fedora>
From: qipeng ding <goodmandqp@gmail.com>
Date: Mon, 28 Dec 2026 08:07:59 -0800
X-Gm-Features: Aa3M54rtQG-k8vpg3x3rd7To2VNPcK8nhCrbWZl2Jn513b7bw0oIflnR8X6dxB4
Message-ID: <CABgadCtFeUjtZSiFkTxs54A0oG-_cwEg9o_LjStVEZjQyEMJnw@mail.gmail.com>
Subject: Re: [PATCH net-next] selftests: net: fib_tests: preserve failures
 within route count groups
To: hangbin.liu@linux.dev
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, shuah@kernel.org, fmancera@suse.de, kuniyu@google.com
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 28, 2026 at 04:26:52PM +0800, Hangbin Liu wrote:
> Please do not reply as a new standalone email. The reviewer's reply may
> contains context information.

Sorry, Hangbin. I left out your comments in my last reply and made
the discussion harder to follow.

> In that case, you can add a log_test after each check_rt_num. e.g.

Agreed. A separate log_test() with a descriptive name after each
check_rt_num() would also show exactly which count failed.

> But your patch only reset RET before each check_rt_num, which doesn't resolve
> the problem.

In v1 I removed the reset on success inside check_rt_num() and reset
RET once per group. That still left several checks sharing one result.
Your approach is simpler and keeps the helper unchanged.

Ido, I was wrong to include the Fixes tags for a test improvement.
I've only run the isolated checks so far. I'll drop all three tags
and run the full fib_tests.sh on both regular and debug kernels with
ipv6toolkit installed before posting v2 after net-next reopens.

Thanks,
Qipeng Ding
