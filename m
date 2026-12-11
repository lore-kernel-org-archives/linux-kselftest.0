Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796955437;
	b=zTvl5feWUzjPLRMDjtSYPr5p8erah7UgVSS7D0ZPK8f/DZ/rgCR2TOwJqhG0bllWImrd
	 rUyFfLjZIFAYMSCZBwEGtlvWVWNMHwLzJ6HBJ2S4eHKz98/mRBufs9gK4RypuG7v6or7V
	 C0Tl/BQsdyEHntJhYo7qUCXC8TCd2AltrB8gLqhW3fZwYiUqUmXnf3+FcAB+IHoyyt+uq
	 B7g+J3lADPKEdFsg/zToZsOdFvDyJ+bsBQkJ3hva8yd2NQuSfiF6ziUTqbH9gV49skk8l
	 EcAb9yliEPBq++z9Zfj/sWaNz/0uWTMN1rPg1VxMb3uUCdZ/P60gAYafMkW5OOUks0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fkTUzXXzlUWNxctH9AxLnOt3h9XIsbAo8V1e8HXStmk=;
	b=AkORt0hebingWX0mG3pPy/f0QMXe5MtZadUXSMbbzy8ueXcg4rOEnrj+bjdqWweDqOhH
	 xPBf/kpFG401L/zslUHEgsTA2t1k3w3q1CzLJDWWx/3HARwyZSSDTCQYE8ULTfOJGAk27
	 I0O6sCpcRrXyUHqgrIBXLQ36vPHMvdJvLsqFiEBUffcmR+JfCAaltd1Uxe2ulNeqY3m8p
	 QHIpnhEnSMavR++1hW/p+QRmD/o5GgBAMM0mSiZAOJq89sxGNpJ9wqaHsIdSVKmxCb/K6
	 liA8f16ZRZkX54J8dZs7JxWRyl+5YUC+RWnL1fYRXvQssztE4YLMefDcHgy5POVqn/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QIci5gkg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2029606A31D
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 02:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2029606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QIci5gkg
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55c7445cf85so80781cf.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:17:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796955436; cv=none;
        d=google.com; s=arc-20260327;
        b=NIMNnwjBcw5BqBmI2BfrYDH+1gE3+WEryM/Mcy/ye4fSG9b2sLYd9F8Vek3L3O9rDC
         TERc9ow7rSdI8qO5le10hLgkmy6VPF/rbVHslTjk+SI/IW1cUS8khWd8W/TvixCTLjkr
         rq7oj3m9wXnbwK7diyr5ereVvmA4+aubVqJ3pc34s/1DvVxjuvdRphe9kp04oD0rmlrE
         87B02p2+YhcxIAGA1hfB+w2K9ZSojHTOZ05+rBeF1b4EmgxbN/M7rVkXyfq7zfF3tCyc
         z15jE/tp638L9FkTCmoxkgP3F/YUU8zU0KGYXRx3Gku4pz3NA/+3FKLQ5t2RKjzwXVxo
         a79w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fkTUzXXzlUWNxctH9AxLnOt3h9XIsbAo8V1e8HXStmk=;
        fh=IIbja1QuTYvJtAGim56jxBJfRASfoOf4xPTqljBQtmM=;
        b=mmN1L9xnpnxaL2XaIvrSjdprj3bd2hPBSmaCK0LETBhjKMDksEnZVwBVc2Wdyg9Q+L
         sezwOwhpK9sl7dhmTe4kgtR7+wYOOiz8qHThEKLeL5vYOFlk965YxqLe6v7PnklQQ/pp
         mCPAebMT2JjJM5nwDuY0KV+api/TqeC//O6XNL73n1WhYx9vOZAxt18gB4tENOFYa3FE
         u2ncvgLbtv7zx8/3dcIsE/PGuCF4OfDv7ZJ/KOOiGDzHzTzOc4VXYtLIGKbpdodolzt/
         VHcrzdNFEnWnOgx5uAFkee86ppDg8P3RHebOY7awIhchXwVtmsYgvwWI0ndBuXSKqaMO
         /veg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796955436; x=1797560236; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fkTUzXXzlUWNxctH9AxLnOt3h9XIsbAo8V1e8HXStmk=;
        b=QIci5gkgiJC5qA6wWpVFGtgA2nTtnQYrJPPoux1LzWWRzOf5Be7y9f6wBlsT4DVotL
         jGaQa4KNei8uWuPGIhy+Bp5Ss2do/YB+co8SVy6ToLpMu5il91tApS0zXGiwYZn3TCye
         JaXDBxVqfTBzezgbbZhP9uby3b3TE5Ik2njj9MMpQ4Qzx3x9FL0q/PYfn9Ldzhj8dDdV
         xW2cHTh2fJni6xG9dK04k042OWgiiSTm5sCwAyWrxiwU5YiVIxgnoQykpOEpMESvI6/u
         t6798/TrRuTjMdY3NcHxeE3UR0fo216K1U/tK2AA8lGKmmXKIbmvIRG9kMpv1uVdsHTG
         3G6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955436; x=1797560236;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fkTUzXXzlUWNxctH9AxLnOt3h9XIsbAo8V1e8HXStmk=;
        b=ZGblqf7GKTCtArmnBiSYa55BYgZhKuI+0hb1sUA86UB/gX9iFMdqPkT2V6XLWWMWVl
         V7huRS39016mc9RF5AB/dBjgn6SQRSulxFFn+LAlgPhqMpsoLeLklS1KGZHbdJSIrJMS
         exDAIh8W2tIhAr3cTtWs8RpduFCKOtV03OS59n8HvHgRrqA5K6VypW1uCOF646JmnNRx
         pxKQ5XDx7kY2/vK3+fAi62qp28xmJnC1SqxCbZ43D6gxqbJ2o6OkbVXtVZvCh9vQSi1w
         HQWW53YsM3MaFIzb4dkMBqG9j/5rt4RkYxsgYzIQsADG3ihdv/gffsYbRvzrnFlJdDYX
         OOqw==
X-Forwarded-Encrypted: i=1; AL+hErFdrvcf2i4KGEgm4iTLcVXr2d25sZfj/oF/HpI+a5hoAaai5ohU/6++pytE2trfZ9c1N7lm+Ah0955HOn7L/xk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IwqVji8L7y1jbwpW9HDpDbsnLqn0SqcHwmHjbsfmiGs6sOViL
	Q5OGr+qVU8P5U13zUMczBIgdfwcPQWRVVJfrf2qai8Vd0gmb7J3cBdL410b5/olTJbPbbScUbs5
	Wj3fVdErnqna6aupSVhLDxLTFDXmbcb6G4C7y+8H8
X-Gm-Gg: AZFdTZd/aUKvrt5WBG9AM+H1qPr+GbaT/VsUrpfw1ctIspEvQCHvQf9L+WF4IprYr/M
	r0caTSF6AQqyNUgm/NgmYhhJNuG+XJBsADaY4XIQDMQxs/kqm67+ealNlwqJ4zhLqdOdVYrDdOA
	NCuB7zQ4chd/xPVvbnyrMIAIJjF4s2uN6n3MzMX7TH9NY2TgovwxCnqOeqs6v5XFCDLBfKsNy7L
	svAYkP5piVOFn/pbxPZLcUl2BT1U601N8fb5VSthI4vWNR7vr6BYrVEn+ESegZricfpxwu7urJ1
	giinR1+HRgqm66J1a8J9tYDCm2jopLa/9PmQwwRFcK8f4EZRKjch0pTEYvjz7Ni+Y2RyTtpF6RC
	8tchzQOItdRI24XNFNPfC21RJOcQ7Jrbn27zX8lNV96cgM/xWhiVqUd7S5lfuRtQMd3iTDgVSow
	fSMWqjSWhiKCtLwSoRFIXeozD1zv6uRZM2REw=
X-Received: by 2002:a05:622a:5a14:b0:55d:c011:7a75 with SMTP id
 d75a77b69052e-55e9bfde20dmr2640821cf.10.1796955435301; Thu, 10 Dec 2026
 18:17:15 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209072757.564319-2-yuyanghuang@google.com>
 <179695259953.3148.10266089508851948200@kernel.org> <CADXeF1GdmyymBt7v6z+1hygV_TSXTSTmSwFteqG_35N+4qeQAA@mail.gmail.com>
In-Reply-To: <CADXeF1GdmyymBt7v6z+1hygV_TSXTSTmSwFteqG_35N+4qeQAA@mail.gmail.com>
From: Yuyang Huang <yuyanghuang@google.com>
Date: Fri, 11 Dec 2026 11:16:36 +0900
X-Gm-Features: Aa3M54oMuUrN4EvUvBrixK1Qvpx9W6cxPGty5TWJss2T0vuUC1O4wGlh4qqyMTk
Message-ID: <CADXeF1FgT4sDe5auYnXFUeOFKc+ZTrp994ogs7ZRQxROT6h8xQ@mail.gmail.com>
Subject: Re: [PATCH net-next 1/2] net: do not skip addresses when the dumped
 device is gone
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, dsahern@kernel.org, edumazet@kernel.org, 
	idosch@nvidia.com, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org, 
	horms@kernel.org, willemb@google.com, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

(resend as previous reply was misconfigured to use html)

> [Severity: Low]
> This patch fixes entries that go missing from RTM_GETADDR,
> RTM_GETMULTICAST and RTM_GETANYCAST dumps, but it has no Fixes: tag.

Already handled in the review thread. Ido provided the Fixes: tags.

> [Severity: Medium]
> Does comparing only ifindex values catch every case where the device has
> changed?

[ ... ]

> Would it make sense to also add nl_dump_check_consistent() calls to the
> IPv6 MULTICAST_ADDR and ANYCAST_ADDR loops, or an end-of-round check like
> the one in dev_mc_dump()? The reused-ifindex case would then set
> NLM_F_DUMP_INTR.

This seems not directly related to this change. The IPv6 MULTICAST_ADDR
and ANYCAST_ADDR loops never called nl_dump_check_consistent(). maybe
worth create a separate patch.

Thanks,

Yuyang
