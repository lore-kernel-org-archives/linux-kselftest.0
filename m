Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144359;
	b=wmpsCT6QVhdWqAO3JsB035Qivn35ufhI42cCj9aoSzSSOwoeFnnUgls+NSjD/FlYbjcA
	 WAGVRZeLvN1itF7WX2sHmmd/pSPanunwC/F3ZqMXMLGZqbpKLNDh6XAbCsvqWSCt9xnfn
	 EIvJiZa+djSJium529OVbClbTd46dHH7gZKcnfU6HdKD7GJSEPINuCVz0oE//+cJUV0V/
	 ascqmTIeLMtIDWL14jPkDqhE6WKxQ/Y9HoFoQxfpTD0MthQuryCVkUMlPmtfHzKi8MChx
	 oY/eAT2Fu4o0lRTfc9Mxe46pT4k7f+HgxNWeu0Sr6qjNPSedq/q3YQcIE37zez7ZFZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CAkuYcKriMdxTBEfT5dlhckZxWJ6Fd5R+bPaLSyZQhQ=;
	b=5jZsXCJfZ4DESxj417wC4icsdQnxd0u9oVAUMGrXLSL661tBHWcmbi9bRn7MIsLkdcN+
	 g4go0/ud5vhskLPqrOXzPlQElbHrQNeIlYAqLVir/KEtGHIoJnfGMN96Oek1njlMPzVZR
	 LI7IcI0HgLvsJ/DEdh8EZkwXoJ9ymifcAQzOrwG119rIDvbUT8P+bmrU/MmiEFYo44mM/
	 0oZsVtRblFwKiEfwuSVD0ZuhzcFoY2DhTeeJaRMWQlB1yyvlbk9V+ObFgmG7LoF0rOqUp
	 hhvpVoiu8ESeoKoIcFZOv1bNHPUn50BBslYWgdvFtfAV0HSAylAuRvWYhqe2B3HeGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=EJNeQ03f;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86036606A31A
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86036606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=EJNeQ03f
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso27506885e9.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796144353; x=1796749153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CAkuYcKriMdxTBEfT5dlhckZxWJ6Fd5R+bPaLSyZQhQ=;
        b=EJNeQ03f0ALuHOiPsXkedWP41N4cn80x+/xQA11uXIv+T9oM6AsbdT5NyHuXsBrqFA
         GcOa+0FhSRbB0TjqJTk51Qc/7hk/YQviTJlSlp53MS3xVj2r1licQDsixf4rlPKeWfqf
         PbIlgaCNIzzzmUXTtSLkoOjC7YR0RBSlwLQ59xIh67pRjtAsLqn/iQUUBjLZCTA9UUPr
         8WJqtiM9um5DzRw7eeZHh93vtfDMHduwqe2RW7qu7wF888CYWFGiWy2VBbu6snqpyJVS
         We/PZXSXOh5BucCo6y5WF53YYSLW+lJMq8EgSf4w9I5RMDAcJcyfjs91Upye7Nuf9hTX
         qdqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144353; x=1796749153;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CAkuYcKriMdxTBEfT5dlhckZxWJ6Fd5R+bPaLSyZQhQ=;
        b=fFvTCz9sivhIIMX19KM9voy3/P92L58M6iXa2pdaytwKOrr6bhHH2eFHdTRjbhVbXM
         RsD7tCLjpErMEfAgnjthAbUHEKB1Bb8F6tYWHN9LHMM8NJmiolUPwpRyKSCGnemFeqfH
         ioVyzSptR7dzoxlal+wzK5JvucznmxDnVPyFYIaRqC0j7jWeIWyUBwev7UfhG0TVZmRc
         Tas22xJrnDiUadUPiAKiGc2u0zAcV5ldyQn4SyllCrVbZkOY7ZykhLzQloxnchAqlY/e
         U5nJbugQdhcQ2GqBMtgp62V7J8OUVxYSy+59j/P+X2mLbcW4X4J9YAyGgTAwuMAQ1B5N
         vAjA==
X-Forwarded-Encrypted: i=1; AL+hErHmli3thnKeCNNDQyorm08bvm2/bTrsEwPM6sj0MrfC3ZtiDsdeV9UP8Ok0JrZFPvoIjKBA9T8DRCJyluLTAXE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HlqIuwqItaHsaBjMFMDZAlsAcXV7ZCjLU5JE8CTkTPUx6g3JN
	cHhwWGdq9RQueccaAFDs8C+y5ML7eeT/7RE7jB22WyqeY7wIfZSzm0F876jc7yt1idc=
X-Gm-Gg: AZFdTZdysMX4KHxn8s9Brm6RIOZ09SctEPbdXw8yP08/vZPSULxOua3IM58fOFBVVdQ
	SOz1Gfj8hVICE2kI8QqGjkvmdqDZAbzRK8VGI58EZFDKzwm/0snWUF9EdNNL9v4EHJyPoN6fcv+
	mq4cwZuQdc28qAWw7maxXy8O92pJzHqJDul5uQBH9Ygcp0rUmlS3x9CS54A0i9x7y5Za/kiISIx
	xCD+oaWCvDnYV7IAK8gOJz07lMi6HOG71MeXaoiplAAKyLyjzHcwpY/gYs52GqWU6Pbi1jY4rb4
	Cbc3OVt9S1uHfxgvCunsCKRUVZzyfFK/Mfk7mugv3/lRWx/HyqyDwTnD41+2c142eR7uPUeA8Yw
	x35mHId6pevs9vVRCN/GZJSwK68BMJ07v+JTwTem683Bi3IVE1KNE/efme+sKyWXerD0gCqekbS
	DC+cT51sYbxq6ZNZ6zZ9ULDjYPG+oIUg+6TQrGtqIIIryuLzSOakFr8PQFvTEV2wbCTIedy1Www
	kSKpwxhvnd2ekSiZ9E4Zdaw/ARrQ7+Ehue23hSg7HIRZHJAZkeyXuByG7O8pYvA3XqZdbSNWU1V
	vXGxsx+eP/kRp5Qz+IcQLtuZe0ma9zQ76WLGFgiVtNABFiUv7IEgZQFJWzkZINcAis6uXpF/kgV
	c0wcF
X-Received: by 2002:a05:600c:34c5:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bbbf7ee3c5mr203063165e9.2.1796144352845;
        Tue, 01 Dec 2026 08:59:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1080082225e9.14.2026.12.01.08.59.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:59:12 -0800 (PST)
Message-ID: <8fbd5150-50cb-4092-b28a-3647dba61d11@6wind.com>
Date: Tue, 1 Dec 2026 17:59:11 +0100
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
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec v2 1/2] xfrm: advance the route generation when
 policies are removed
To: Ralf Lici <ralf@mandelbit.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1795797791.git.ralf@mandelbit.com>
 <3c91d1fc49e074fea1e87a7fdb8d4157fc42b342.1795797791.git.ralf@mandelbit.com>
 <2027ff78-c342-4ab2-a289-c343f0c4a457@6wind.com>
 <20261130165103.526794-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261130165103.526794-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 30/11/2026 à 17:51, Ralf Lici a écrit :[snip]

> - xfrm_policy_delete also runs from the policy timer, in softirq
>   context, and for IPv6 the bump is fib6_flush_trees, a walk of every
>   route. Policies that expire together would walk the FIB once each in a
>   single softirq, and both policies and routes only need CAP_NET_ADMIN
>   in the netns. [2] turns the IPv6 bump into a counter increment, but
>   that is net-next.
> 
> For the last one I see three options for net:
> 
> a) defer the bump in xfrm_policy_delete to a per-netns work item, like
>    policy_hash_work, so that expiries coalesce into one walk in process
>    context;
> b) keep the bump synchronous, as in this version; or
> c) leave expiry out of this fix.
> 
> The first option seems the right fix to me but let me know if you prefer
> a more "minimalistic" approach for a bugfix commit.
Ok, let's try this option.
