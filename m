Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381862;
	b=NAgwvuo/YNdl7cPVttNHPh8jEcaJTgx6KHoO8Z0w2pjcpGm/JMkcVnrBcat3gzBZqmGf
	 p+hJIdF6dg7nzMRlLxjBSyxTWGbFBkGn9TaCJjYJoSi+4pC4JhbRYHLUx5iFR0idPPqhF
	 pODITCMHD+sKTfe9RovwjB/VTQ2WVijGy2IBMlBJQKDvQvcDw9/XuHkguzSCEbVydWPJC
	 xzrzn3MRyP9ioX4j4ej7iogYwT2zoaDFc4jy0G3pdS0tw35CN9G/rlsmquJ7aNplUtQMI
	 UHQucD0MUm8XMnsWwOc9Noqg7A4B3KJ3/a9GGY+/hASJAlORX/+kz08hC4ANvW8EmmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381862;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OlH1RNnXpNMhPRfZ0EwADr1OZ/yMJdUUQ4pkmJ5fjJc=;
	b=aZ2i4qC7QUPekFJLl/KvcJFzAuuZppFdwOx+3CavRYURxhNm/myccRu3CFhZ2eg56EUG
	 KMsV2ArNdTYmn0RN64D/SSV4vplf1YcDnDhNQdS6uwSCSq15IEJR2XsR0yW2vygdokRNy
	 suOTpC4zml9/YljYbVZgL/3tmZzfSjb8htAIu7a1oZWNUMVm9qTZbO23qH2M+G+m8D4SD
	 Yjdmlz25nxhFwuRANBLvDVvZvW6qqGW5sL2bp8XO6yEYR0j17vE34Tp7kjsWMFx5uXGjs
	 iqZ7nFv7piU3UnXTCDZgoYLzyofRcBEGoj+YdZK5YRTmId/Q17W65SY2vtX6VfX2z+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="RShDTCY/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q+kuKYYi;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B510E606A330
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 10:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B510E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RShDTCY/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q+kuKYYi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796381860;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OlH1RNnXpNMhPRfZ0EwADr1OZ/yMJdUUQ4pkmJ5fjJc=;
	b=RShDTCY/Q6Qw1YChZzdEly4CS4nLwmzkMa3EiyyDYp/y7lPacQLDiEIRwI4LpneY1HONMn
	KNTkjwl5SCajBB/aG4yEWDTe6JiEpYl+02gOL/FTcPY96F9y3KD7xarFhaEASvgeAQmK3z
	lAn8r1kBKFKU9UlWqMOrF2JggaZICRA=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-583--Avp7oLdNyuxKcnTxgC3hQ-1; Fri, 4 Dec 2026 10:57:39 +0000
X-MC-Unique: -Avp7oLdNyuxKcnTxgC3hQ-1
X-Mimecast-MFC-AGG-ID: -Avp7oLdNyuxKcnTxgC3hQ_1796381858
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4c42d1a8d38so528214f8f.3
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 02:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796381858; x=1796986658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlH1RNnXpNMhPRfZ0EwADr1OZ/yMJdUUQ4pkmJ5fjJc=;
        b=q+kuKYYiX2mHyeJ7PPDmhymgSSxdMFlSbP+VycC1Y/Mx7sjWqJtAnCKTW8VOZ8hrks
         e+jUj7h/74Iwjw54wDqRuMavg1ZHPcW7bz7tljsa6w151Z/+WVEilV/2LlDWkIfsDJif
         KMBCoe8knN2GotNlJJMglRmCFUAoWbz89vBkMG35BL0kKSvHtfrOif6yKPpYmglQBslu
         0xov/S+lj0R6p4ilLSMLRrVCqySd3r2LjRsXpacQ90Gub9PdO+cnTqQBATfkYMXUjUb9
         RjansY5cXABUcXxRyc2zGFspK1ophWHrH/RJnJy1hPH9qYIl81+e4yEoUQ2jhkK0tFob
         XLoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381858; x=1796986658;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlH1RNnXpNMhPRfZ0EwADr1OZ/yMJdUUQ4pkmJ5fjJc=;
        b=TDU+9WaHdo5ZKXfiWIsJ9aNJqakULAU29ZKNH8usSCatGB/OA9ACbz0jfqXwSiQKEg
         V8DYXTcmr+ClkLjr6lkMsxnTEhpkF43/dGxAKZE44gQJpl8FzvkVD5VdR2Kw93eRXWdk
         taswF9lX20du92R8OF82+FPonDdTlUqwYwyoqTC9BPU72V1CGS5QIEwdDA2de05qL9Ef
         nB/FPp0ZuLhcM3Unjvx5E+1zZlWwSgnmUL2MbRUHXRhdUfT3jPLtyZzg7ldV5rG0dtcK
         rdHOJoNk/XCBHE3kaMdSX9gWyGQzx1rtZojTKs2dR2hFCc6icyn/DHIcxeybhOecldqJ
         DrvQ==
X-Forwarded-Encrypted: i=1; AL+hErHNXJ4s0od61IcYazNkuy2P7p5DQdjXPNFQMR0ZUGSZTHZUCqnKjbOKJZYrmmeMoVrhOg/ss0wOZXgzFgzLryk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nHg1794ilYEk+d1/HDWkcl081V0lRqQis8v88hohza5tvCz17
	n+Uj02bKLKNbkq7eoPtN4vBnfdThKTYVCFL2yQj9gO2OYsHidrOwIY2EpJWHEdgJPNB/WiU7TIX
	f3WmY65ScJYR0bSzaA/UJoHjZ4kWcd9Ts0mMEkP8JSlgi6yTmHgRbnU31FVXePTEoshwo5w==
X-Gm-Gg: AZFdTZfteTLf1lVOhve3SKbJr6wqc9vaDgj5y4oMs7vqGKqWOaWPpnxrDY1ihSK3aNU
	N3ScC5ukGZq80M/8aFOB4whUFmPd3lgTSmNoSDbgB1AD/1CaAmV/HknfPpHd3ZftMwfTwODpn1C
	vh61Tpo4E71Xq6zJLlOalVi5ztpVRUmmRfyyCnh92AsAtH0khV2q/HxjSTDTx7rRzq2skSCnD+B
	n0c2uXTg0TiW7vDexMHNPtE2c+8PunCc+8ix/WhIRDDVmKEO9H0cPH5wggKUQHsKvmx2c+44vPE
	slXK0ks5IuzZixmYS4vXvOt39h6P+Qyw1QY7iFlpm5Rqxd8MDL9EIwgoPo80638gVT31ocT6cKz
	VF7ynaViaMMCWiwSNpPFj3EeLSzlfeUwGWcnmtToZQIElpn0Zm+thKHPHPq3sMEqbrO2O+D4Txo
	7J63ERnkwr8z/2A5PQwt0o7etWhl/u4viuLKpZcMs5nJw=
X-Received: by 2002:a5d:5f85:0:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4d1e8dbcf2dmr3103148f8f.15.1796381857755;
        Fri, 04 Dec 2026 02:57:37 -0800 (PST)
X-Received: by 2002:a5d:5f85:0:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4d1e8dbcf2dmr3103103f8f.15.1796381857328;
        Fri, 04 Dec 2026 02:57:37 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm4519352f8f.32.2026.12.04.02.57.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:57:36 -0800 (PST)
Message-ID: <59dd8946-e327-4847-9bb6-99e9aa5e391d@redhat.com>
Date: Fri, 4 Dec 2026 11:57:35 +0100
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
Subject: Re: [PATCH net v2 2/2] selftests: net: test IPv4 nexthop fallback in
 the same trie leaf
To: Yifei Sun <yifei.sun@inria.fr>, netdev@vger.kernel.org
Cc: idosch@nvidia.com, dsahern@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, willemb@google.com, horms@kernel.org,
 razor@blackwall.org, shuah@kernel.org, linux-kselftest@vger.kernel.org
References: <20261126162538.2509994-1-yifei.sun@inria.fr>
 <20261126162538.2509994-2-yifei.sun@inria.fr>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261126162538.2509994-2-yifei.sun@inria.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 17:25, Yifei Sun wrote:
> Check that a lookup bound to dummy0 selects the preferred route, while
> one bound to dummy1 falls back to another route in the same trie leaf.
> Cover both a shorter prefix and a higher metric for the same prefix.
> Run the same checks with legacy nexthops and for IPv6.
> 
> Signed-off-by: Yifei Sun <yifei.sun@inria.fr>
> ---
> v2: Moved to fib_tests.sh. Added legacy and IPv6 cases.
> v1: https://lore.kernel.org/netdev/20261121182031.36626-2-yifei.sun@inria.fr/
Please no new test for 'net' at this point of the cycle. Please re-submit
2/2 for net-next after that the fix will land there (around Fri next week)

/P
