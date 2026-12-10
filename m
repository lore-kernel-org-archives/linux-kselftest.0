Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922254;
	b=ArD62CTTjYKvVoMlsyfvFsQHoSCRu974IUO+Cg8Xe7XEOI1BdwUbsXIgTunakXaMDDwq
	 w4Py85Z4FI8NtG0jXd8xmITUay/E3iRXzD3WFmMAZY2luKBFUWtJVsThKwyGcJMnQt5ZN
	 fI0WBUMgmmsLhTgMAafcWTKU4/PEJzxJa/vV/4kslbS3FR2UkN15sK6QLcB/yd3U5JmyQ
	 ZDU2u5CXtd6J9hPlFBgiT8eg8Ic/Iq5O08L0AyDirGnQgJrgEpBnF6rXfpTRHYonh++Bv
	 KCvfGQQF6V+otMrdbpV7Oaq8gh/oQfDnzB4496P5SeMcE2v9cJ72Zjo9PlDOS8t1NAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5FK0PhShBreRel4cFJuCYMwhKtbchB3+z9ZKpMGYJWI=;
	b=TZZTSw8NMQzzGVRusPgwnKF/+EAdvfDFhdsrUtE1W4XUWRKMHzl7VVrWK2YDVt0BSVJK
	 scRnBzhGMOC8ZJamtXVr7Ild4onYEAQRQRFKhJoVCGw8ebw6VVuo+mkw32S1AoNtpv/la
	 qE1awopKB6qX0rOE05FLqhetuHo+nEUzQn3rEJFcYTUUdCCHTfoQdQqv3YArm2yTtjYvV
	 pBHO1eSskeT+VawAwALdhrjzL98KDpo+dezmPGzB1pQwy5WtMPXklo9azrZERiyxI8i26
	 LdnONBDBKOdMmxhzakjO+TbIshCkbVMa7Ps3Ux2VYCp0+TvNzupcb1p4d2YKNJax02A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=hEtmbAAA;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298A0606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 17:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298A0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=hEtmbAAA
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so34895e9.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 09:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796922251; x=1797527051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5FK0PhShBreRel4cFJuCYMwhKtbchB3+z9ZKpMGYJWI=;
        b=hEtmbAAAFtN0VVAvrg/Jr90f34PtgJL/xoZxFxyAyeeXRjS4lGrfQyLa4EyC/goMzp
         SfCZwnb/biLdVavKQUwBzzUadSP9tK0SvbqckqEOsTADs122HfZ3VeSCyAfW9R2+6StA
         fnQKRCV6S/M4jJzLKgLEXX7ICEHg2F7gk1MuAEC2iGY9Q8J7LfZChSwrwew+eO5y8AUM
         2hkPsM2JjI6C0XLbmgcjcNOZFeLWFwU3fQSdnmNQeyI6HtOjsf/uHSkcfRL6z5fYnYR+
         Smv+f6GIxLtPRuR1ab/kARH3bv0GTZfkSw7UU5wBhrVJXTGRTKdTsmi6qGuunoHK2GWn
         puvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922251; x=1797527051;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5FK0PhShBreRel4cFJuCYMwhKtbchB3+z9ZKpMGYJWI=;
        b=nX+WJHWQFzV+ofERdFUnjJp8wtN33LwAKmtb61AmkZ5GpQrzA3RaqMxDM9jf2izuHL
         hxPXmaOnvnS3S2AWHPTBzmSVPaM6Bobqgw/L08xETGAfPovu8I0GdGYfGtZgC4yZ1zVF
         4UdReC3Jr1JXZAIkUKdAMXuSO+KuACf9NNIRQXqTCCG2hdI5OyqaZmX0y/f9BsxYXRts
         SKe2P+fc9CxtRrW5ed2LxoPePPnry1YxuKbuKxWbodKI6JGag154FGDlCjI7Dqmz4KXE
         dA+aozIkX8a9zLrkAuW+N4PEQrKK42EwTk7sPZf0g2EUAHUG/iHrTAOw+1Lht0f6eSnS
         tFMg==
X-Forwarded-Encrypted: i=1; AL+hErFlsRYNxKtT5xiUQwAjIdZkVcv0jSTEdD9lYcY7VfZxyMfQlehh6rwiKynriHgmuhIBN3sl4x0XzrN8Rw61XL0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HKJO8ccRL3+wHh/Z9zQRO8yTZwnAQaJ7nt8qCm6H02WPykZMp
	OWlrgxdHYpmvdPmNXWlse/3NDXErZrtQyjcncXO9o6qjp7F0DbT9zpMipldFav2keWo=
X-Gm-Gg: AZFdTZdmaUFPoRPOJY/3Rab3uDp7PGw6qrNp2keOLwSNwdEgEQIYX0wxQe+bIepOWrQ
	QAL3y6UlIrlKKBPjSGewxOPKbX6711GhQ+j1JfUjSBUqs7kKtiVSNnFCGc8SiaU0QRxODQba+ua
	lvNgqgWq8VB9a7IYv3XN9S+TEfXhOsAD9akB+cTBq91TutBSiIGAXd+FrU09n/4C0Nxmj3phkXi
	ZfvJs0Xfc7lXk0L9Za089hW5KSSlPFzfVHe5Zz+XOWRwIXmAoFGU2rWgKmYTeC//Qg0XjTUrKpM
	/iDp/lU9/516wxXv7CVleuIprBkihHBnEZvuloRMLawhE1BBrfdcPMs4sEcnyllzys73c1EwT4t
	9DoLxRI8ExB85TZ9rYvR17YqE48xY+byVTtNcR61pepZZbf7ySzlLG1K6YlfRc6ny/hZ0oubP7z
	mkEYXBse3fAqDHM0Zx+47Noo/6tEO4B/G1evoHZCs/8tNPUFQ6/8vgBFPIiCK9KFwciSkklnC0k
	FgRQdzbJyNARDWcXBua9yCnQnzZkZ49xBXrZlmetbfG9sgvZhUAug2EDrzSgs67WdpD77oBJylS
	FqpRtcY2Yjd3ao89mbxAaO46RaGjwL34u0UriKD+iipw4gr6+YAIkfQDWwaMoxdL5OFJcKCGnzA
	zkEgN5DeGHvrNqC6nW0FeucZ5jcw=
X-Received: by 2002:a05:600c:5909:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bc277f7bf1mr405975e9.0.1796922251492;
        Thu, 10 Dec 2026 09:04:11 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc26e64346sm2973835e9.0.2026.12.10.09.04.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 09:04:11 -0800 (PST)
Message-ID: <b1864d32-e2af-496f-9526-131547dbc554@6wind.com>
Date: Thu, 10 Dec 2026 18:04:10 +0100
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
Subject: Re: [PATCH net-next 1/2] selftests: fib_nexthops: Reduce torture
 tests run time
To: Ido Schimmel <idosch@nvidia.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, dsahern@kernel.org,
 horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org
References: <20261210114219.2103883-1-idosch@nvidia.com>
 <20261210114219.2103883-2-idosch@nvidia.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261210114219.2103883-2-idosch@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 10/12/2026 à 12:42, Ido Schimmel a écrit :> The four torture tests run for
300 seconds each, yet they do not
> reliably reproduce the bugs they were added for. The control path loops
> spawn an 'ip' process per command, so they only perform a few dozen
> operations per second, and since the loops run concurrently most group
> replacements fail because nexthop 100 was just deleted.
> 
> Instead, use a single 'ip' process in batch mode that replaces the group
> twice and then deletes and re-adds one of its members. The second
> replacement is needed since IPv4 only performs multipath selection when
> the replaced group has more than one member. This increases the rate of
> these operations to thousands per second and allows reducing the run
> time of each test to 5 seconds.
> 
> Tested in a VM with 4 vCPUs (as in the netdev CI) by reintroducing the
> bugs fixed by the following commits and counting the runs that crashed
> the kernel. Both fixes are in common code, so it is enough for one
> address family to reliably reproduce each bug.
> 
> 1. commit 90f33bffa382 ("nexthops: don't modify published nexthop groups")
> 2. commit 563f23b00253 ("nexthop: Fix division by zero while replacing a resilient group")
> 
>   Bug  Test   Before (300s)   After (5s)
>   1    IPv4   10/10           23/23
>   1    IPv6   10/10           23/23
>   2    IPv4    0/8            40/40
>   2    IPv6    3/7            35/39
> 
> Signed-off-by: Ido Schimmel <idosch@nvidia.com>

(resend, CC are missing in the first mail ...)
Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
