Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033305;
	b=FwA1F3e5hT6XaI+XFYfZRE1sjKJiYsn7cKbFpuMzNWbMoJZPkU+cF4zLIOIZek5AuKDy
	 5eFBIcBHN6lsir1R3uQ9Rp+Vj3hVDLaS44CZ0yMdQRCvwEpIIskXCHJs9u5jiwpBpmgXF
	 cfgTdOx+uaBXxXm7nlqGpJXSzbfvvAqyRayY7BzgutqgFUzECyGlMNp69ycMMGAiEKmp6
	 qoy8X/HkirJBupQYC/lF3V3XT4hH9sODPgEDD6S542b/iDstv4lhDQqdPJEZeigWvQc7W
	 +7WcHly3Sl95sKKY2hreYpLhASfVYBSbpv0ZKW1wxOjtnrTdvsYDgQI4jUIKebkjsHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NcdEKVKDPgxxVVqbw65DamAEw5HVFR1VKpERYWSv1yQ=;
	b=BiM87RJpjDjt+/9R4y/s2b//bambfVtEmVL4MjswLOSc02qFbUB3QVU+uQ3He0v+NoYT
	 k+HxXWFGDzKX96KTNvnhZY1u20BCiKzxW+Hac9xaA3oeUbZGKcQ9JZ9EV9cpi7HDSBNH9
	 0Yn1V0sgJJoPQEOb1LIKTF7/Zpr8d+pWCZQNmxSS//KMWShvDFgbw8+Rh2ecz8wK6LrbY
	 jBb3JrJ6CJYqtcRaJDCfMLogQRX+Z/EYp/R3rHDBzW5YACMruZazszlqbEr0B7BEyF/k6
	 bieUomyDFug+gN8RGDI7sze2boLr8mMtZFUJLuhPnMT8yZNjXv4bM1+pT49z95lt1ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=Za7rr+aO;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E801D606A31C
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 10:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E801D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=Za7rr+aO
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so8411465e9.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796033303; x=1796638103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NcdEKVKDPgxxVVqbw65DamAEw5HVFR1VKpERYWSv1yQ=;
        b=Za7rr+aOL+NKklQbDmM63GKWEwCkzmzKtRhw8vEKid/DRr+iQSIyb6I9w0oVtkZu62
         tzJNcmxUoQCToAjB5Lv5LeeKwxH3x7HKbaNQTXz57ze06F4yQpsml1Knzbr1p9JOI/xL
         /eBUYcftvaTAzZXRg48Y1MpDctUZRb7SMPnMzUm+opg2pX2jI/1yJmt99inSjLR7ZkWn
         YPWV2iYLVDKykvH6tKmpqaVUnAqaPpa+b4jFuDY2H1mEt39PPk39UsSRlj/8l4ANp49q
         UA9gtjHWaYbHMQ8MvCOC+RPZ71d/mKQiwEcGU3ROznMfboMWErIVqc+rJxtb0c6UKi4P
         +orw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033303; x=1796638103;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NcdEKVKDPgxxVVqbw65DamAEw5HVFR1VKpERYWSv1yQ=;
        b=OWKC3fRx+NNY5Rm6+mseib30xZdgz+jI+v2S8XGQeEGfgcbw9RrLpVfS34Fs8qugTf
         bOHns0FjEq+TiixqPvnvSstqViD742OB+C0dq+0C6j7FWQjIpJOAdeRlwveDIPVau1w3
         vj6+WoSuFU7wiVP84mtbdMXNrPVqZk/IoEhl+nyjJSg0m144KVAugXGmsCiCY8owHO6d
         jNCRnCF0Nd8JKvrs8sj7GJ45YIfyculaKrcC2q19tEYYqjq+fXKBfh/4d1rTCmDlPDTu
         tO+d+xTo3txIKxIxGs9kwGWzM3sFRuqd/WXOAI4zNbGPyDxIDZV32KOrz4E8mgyED9eg
         JIeQ==
X-Forwarded-Encrypted: i=1; AL+hErGqlmoUclBgyOa21MfYG9gxvr/+GkC5BiQj6kQjzXSVVcYRvCAVW2qT6FmGDtNBEG/XxP2t/SK/BlzuPj8oYPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z81u2/ngcDA248ApBJqr3XyxhEgGi5WfKO1FVKLL4xZDcQZK9Sv
	UXVlouJGJYGjiOVs9IaGmQQ+C44e+uqROO5PBPOd+gf/ISkKR9mvdaatveB90bRYyWp1Dl1Yy7V
	PIrmPaC0=
X-Gm-Gg: AZFdTZc5V8rGzY7GF/aKvHyf/RCc18N5c1G7DRY4mtEE12UHifpTuWKeTXhidZchFF1
	PATtC4MUDIn/IK8GEinjXt9iYVVUkRROwS1/+LcbIypWQMO+mANUMqiEfzuVRMC5NMF+Rrzb/PS
	XDMLE0hHXWQKIt5EzkmgoEuvw3Nu5e1SsoAn1IwNP/xgv/H43j4uW8YVzjLP1isdBq+3VJGVmFX
	BTK4asFbF2JInorsGw7rfil7+VMdCbM0VuXvaGYYfatdkuvfxBr1ld0dn63veljHrhzZuVUNNKS
	Ba0DrajLAxY8ZasBkq2dE76DNBhE0BzmEYg9mnR7gyIgIF03zs33F9i7v0SVX6XG1MnGUfy3RYF
	sj9pGgGzTXzpuZJmDNaD/NxK15ObnVrfC4t1Ivrkn0GoTDThOhJhsASYMjGQoJC8VVjMcetbnyn
	689fx1st1ZkdAbzFf9trrBLLYAyFCS4geSkelBL0y7hWQL7AP63sR4/MYk3cSrPgITUU5PJ4mW4
	1j1HuWidH+F8Z+E9VQ+ue29hFjLkfqkYs7AUxe+w47l7t4SoDQGcvWzZPiyPqOQYa0QfzpBHdtu
	yIx2Vfh5GHydXKd4922DycYEHHZU79Et5rSWFLtFhCE49EZxMDpFTmjDLgnB2GI0SAYY9HY3ixN
	KMExeAA==
X-Received: by 2002:a05:600c:1113:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bba9f68bc2mr201581195e9.0.1796033303189;
        Mon, 30 Nov 2026 02:08:23 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm782108585e9.2.2026.11.30.02.08.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:08:22 -0800 (PST)
Message-ID: <2027ff78-c342-4ab2-a289-c343f0c4a457@6wind.com>
Date: Mon, 30 Nov 2026 11:08:21 +0100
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
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, ipsec@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1795797791.git.ralf@mandelbit.com>
 <3c91d1fc49e074fea1e87a7fdb8d4157fc42b342.1795797791.git.ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <3c91d1fc49e074fea1e87a7fdb8d4157fc42b342.1795797791.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 27/11/2026 à 17:48, Ralf Lici a écrit :> Only xfrm_policy_insert and
xfrm_set_default advance the IPv4 and IPv6
> route generations. Deleting, flushing or expiring a policy does not, so
> a route that a socket cached while an allow policy without templates
> matched its flow keeps validating after that policy is removed, and the
> socket keeps sending in plaintext although a policy requiring IPsec now
> matches. xfrm_policy_insert also advances the generation before
> unlinking the policy that the new one replaces, which can still be
> matched until then, since the new policy can be linked behind it.
> 
> Advance the generation once a policy is unlinked by a delete or by its
> expiry, once after all policies are unlinked by a flush, and after the
> replaced policy is unlinked by an insert. Socket policies only apply to
> their own socket and are left out.
> 
> Fixes: ee8372dd1989 ("xfrm: invalidate dst on policy insertion/deletion")
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
