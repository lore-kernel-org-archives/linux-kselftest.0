Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922351;
	b=pACaZZOLQ5ELXu6FfUQKAGwLycg8H8KdX0cGUnuAGYin45hFasxIN062jf4VJnwSeDpt
	 o14izZUa9Q81sQUnrseCWi+xwno8eeBO6Y56mV+/p/RT+RqpTaCi26bh9hW9EFFGvMc3G
	 Wt4S2k5p3FQ3ef72TcBIByVdsdtu+9PQqNNhuzMkfe147xbgL0qg0dV12kQQbvKUKCpwq
	 HpYV6qJrvXOyEIVg0efuMxf67ramC/7cUNbgQBYXQF8EosKJSWBRRAp5MJ+2hLRU5YVrN
	 YGzmtSplyE8mSGHobGixW6YB6NIhUkyY3cs7hXALiysl7lZAgKPe8uimyBNtzDOaYNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rVrg54TZtE4oeDG0/uvE2VjM14wejuTrJ2w6VJJL6PQ=;
	b=pYGw3ss/ZIM0I0bObLfBdoZCc3afASMbxyAHb1dnTyWNzBU2B6DgRJqVxHDL/t2iQMRr
	 VoLR+rhLpQKkRbPBNHRmPk+7spzYf+Ah3owCobMLMieyc2aC2PdOZCvxr3WBRg6jLU9cn
	 nkCXayjHfTwATNKBsJAE3OzbP5/I+0AJal7w84ebqXrD4KN0goD+UNtxNAn3aT5lSEjxP
	 GNiLX5ossvL2XBsvB9zyTHH+OBiVhQWY+1pWKeRombA5ZmDFZ+MSsMjGpYjsv4He4B53x
	 IVM9KoPbZD1VyDmj+XpvrqQjADUdAFogwlPLaxC9hf+z2DYbVBWhrS/ycXpGkY+ATyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=iYir0eVg;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77CF606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 17:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C77CF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=iYir0eVg
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso22095e9.2
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 09:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796922349; x=1797527149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rVrg54TZtE4oeDG0/uvE2VjM14wejuTrJ2w6VJJL6PQ=;
        b=iYir0eVgBwIaexK62y/55XHAHvIA5i+MWgnywQrin1IPXywVADX32zV5/mznxKIl1u
         jKop6SoXC1QHRiNDK2b9Rfr04nblxsAQ45eGBX4BqjkZ5rsVyXVFj72Cln+CzZmx9GJM
         OOIZ43QQekftIyO7VMGdifma4xaNdd2d3LcwxB6WeHuR/pYocGeLMtI2NTbDSu41oDYO
         kSOFoH8QKHXK0Ogpu2S5UHaT7iDc9CTFiuTtJrjWclOeY0TL+uTnc8YYrvEXs0NQtYld
         8AvMnq9Pjv+WnPMxHg+qBY7u272aZMoSoSDysC8zkCpS7qnfZiHYVt6X79xIc5XrOxmR
         GDRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922349; x=1797527149;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rVrg54TZtE4oeDG0/uvE2VjM14wejuTrJ2w6VJJL6PQ=;
        b=k9WZnRmke7hmrccGQZKDBLql2Tp/bVaMiMievwPySsGDXTZTkumdNGbQm5quqtXEPj
         wdttg6QinmRXqRTYm6GHgIRkLJzfkBg/7psGumcR7fR2V1l06myoaHqmAwEeKV2JUN8n
         b48eCPrp03+q6H0tu/WBwGWiaS1Q5InVBIb0rV6gqe2gZ7JTdUrO6FAnmD/BPUHObzVI
         WkHTui6UIRK/QJvLZ34IaGZnLTY92Y3AH8EfxMxCx+3wLuV82sbiZf0g5q4hel2xFFvT
         VTTubcYN7IQA8AkUon+7Kd5byGifFAtZ7KoELslzpKrfQItAK08RyDFkgyKUXJ7xfrkx
         bv7A==
X-Forwarded-Encrypted: i=1; AL+hErHGW1lABvGMdVy8BIW2MKXfZqBLPrN7ZF2N2Qj2Q9U0vcCysPDJxFoK57v8D9QCcRTUWyorOk0Vg+vRuQEUDrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkuAJhpjzSl7qPN9UkE1VN/pU2AbYnsSFtFTSmUj8XAJHzvarw
	SI5rVEQIGv1Sl/XDwc2OrySr4Dulhl0HhTBtcDDVokR1Q9jHc4Zyf46awfqOwsRwEnw=
X-Gm-Gg: AZFdTZd8/TBo89pxIA+SrpPuS3XOcMnZbaBuPgQQwftRAPYnvMhDNGiSrLm+uzp86Hs
	0Uo2VwJXydNQh6hbp5EKfr1x6pUVUWHhx/D6zLhuMLQnNtY5zt5MMn1bbDdNpK7qw9egwh4Jhpg
	sVgW3hz9FEsBMNRh+VuoAY3AftO7/TfbJUa2i0Sz5iIj1l4i0LDMymFM7We323cZwy2XUYIloX+
	55Lleb64MXf53DAZxwVCWFV9w1sxZtgVmqPc4l3Ano91nFx5XP/3EReXGeh61GgrwcJUkNB2RQ8
	vWUhqNDOqhF+BaLLNQ/9CBOE9XhS27CrWhI5FPpFTT27K4zFmOcNL4rDsupfij1L8JtdMxfNNTn
	Sjun/W9ibcenNDyxaRQFOR7Hx22mLLK0NukCjhc+f+HvRMngeCQrHwhfabWgtmq+YDDYrVOatua
	OHjbfZTjzmldX+anubGhI09kt8Xj/pZ924P88bxE1H+8goD5rdCcdJP64nY4cJ+nkOWa+Z633O1
	atHJBWkRHwnkKCz2F21DMMwP2kcDwsddbAf/BkXGrL3iYuMjHiZbEIW8n9cRetWSR2MqdhImKuU
	l2BfvikfETQhIaoJo+MVVACmuIseXnHU6/JWhXkgO8san0oec3l+1LgrhZGTkLN+fKVnR9wRbba
	4aez4XE2lyvQ9v09+fiwrErDyAi8=
X-Received: by 2002:a05:6000:5c9:b0:4c8:1a8:1fb4 with SMTP id ffacd0b85a97d-4e0f779e538mr9857693f8f.4.1796922349125;
        Thu, 10 Dec 2026 09:05:49 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02e188fb7sm14374756f8f.42.2026.12.10.09.05.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 09:05:48 -0800 (PST)
Message-ID: <2097e653-d843-4e54-ae32-e1fcb838b44e@6wind.com>
Date: Thu, 10 Dec 2026 18:05:48 +0100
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
Subject: Re: [PATCH net-next 2/2] selftests: fib_nexthops: Reduce FDB ageing
 test run time
To: Ido Schimmel <idosch@nvidia.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, dsahern@kernel.org,
 horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org
References: <20261210114219.2103883-1-idosch@nvidia.com>
 <20261210114219.2103883-3-idosch@nvidia.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261210114219.2103883-3-idosch@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 10/12/2026 à 12:42, Ido Schimmel a écrit :> The FDB ageing test cases bring
the VXLAN device up and set its ageing
> time to 1 second using a single command. The ageing time is changed
> before the device is opened, so the ageing timer is only armed by
> vxlan_open() with a 10 seconds interval and each test case waits about
> 10 seconds for the FDB entry to age out.
> 
> Instead, set the ageing time after bringing the device up and adding the
> FDB entry. vxlan_changelink() then runs the ageing timer immediately and
> the timer is rearmed according to the expiration time of the FDB entry.
> 
> This reduces the run time of the two test cases from 21.5 seconds to 3.5
> seconds. Verified that they still fail with commit 7308ef8b4a67 ("vxlan:
> Stop rejecting dynamic FDB entries with a nexthop ID") reverted.
> 
> Signed-off-by: Ido Schimmel <idosch@nvidia.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
