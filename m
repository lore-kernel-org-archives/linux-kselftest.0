Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809621;
	b=ttLYMARZoA/H8H9rJjlU5CTIVp4Ph22G3G3VMVXKySfsK+8p6tX9bnmQ3AffOc4bYD0G
	 p7hPpZc9M7M7xr+pBp13SC4HiRpSXNSkfHCs33D41LYxSApEqsHho2cNesbU1hVls2moT
	 lRpJEaM8XlUCLOEI2DP0PxMpVcaMWw6EYAqDj77+sZ5sOntHGMR1rf7DODH/x/TkA8PXm
	 Nf6Xapk6QsGd2wK+/MfHvLbtAdPnYrLh4WKidml7VsGcT+2nFAkyH8pR8t865UCH8VPnW
	 7orXxUSgP+43pokoj8zjIHFIx1CYs0B1wt6xKshU7wJbS2RcMST+I1wdUUny2I4Ly+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809621;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kaOJnzefU3vrkpJOrVNDlYUSnhZ1o3vQ/3wOWaZrWYE=;
	b=eUznTu2HoG8GeIP+LROQdHSM7E9TkNJRz2WUPCZSKitJM95WkAaiETcGHZzbzDzTQZtj
	 UXt4jHvTnQDxm7FrkUN/1y1+f/vKOLJxSim+VuHxoOK6yBB+mOooznFYnzfgrW0VoW9HP
	 jyZdhygjlJgegq4t0ZUoOFQyzoYebePAuccfY8i7jrT1LZcf1XcilJkqovTwxrFA2QueE
	 C7cYLTeXQ8HqO8LVQB1esv5NfeRfTUuzS7XwUDyNbvNhY7NvSYDEzVHNtlEzv89CdYZGL
	 llHjLpKIrLHWi1GMygDTZ1RkJaARJj3ZHuxHUYNmKQwviCD5GCe+XWpNioWufB3wYpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XixiohpF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=s1OltB5F;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA443606A681
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 09:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA443606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XixiohpF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=s1OltB5F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796809619;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kaOJnzefU3vrkpJOrVNDlYUSnhZ1o3vQ/3wOWaZrWYE=;
	b=XixiohpFMdusC50XbuVewnnhTpunp6Vj50dnVLPb7xUy9+8NsBIf8W1MBNkNEkt4mxUHwd
	krmAJYkbcGzrh5o+mE4fClX3cZz36c/OEMrCfe1m0d7hKZCEewX0VRethC5Uzo7IwbA4Bq
	g41UbPZSjTMvKcK4MoX/y6APru2ArH8=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-624-Tlx_kLy6PpmOa5FiZd4vYg-1; Wed, 9 Dec 2026 09:46:58 +0000
X-MC-Unique: Tlx_kLy6PpmOa5FiZd4vYg-1
X-Mimecast-MFC-AGG-ID: Tlx_kLy6PpmOa5FiZd4vYg_1796809617
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so4188125e9.2
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 01:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796809617; x=1797414417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kaOJnzefU3vrkpJOrVNDlYUSnhZ1o3vQ/3wOWaZrWYE=;
        b=s1OltB5FcPYm5KR/LUYw3gwkOD3eSoJofOmvTzwdiXs8tutl6v6Pi+WXL5lYsUkyiI
         5/nonVt9ch84n2E99vvjQCsFfKjP3N1kIoyF6+EHszWyCl1orX6NFZDGxz7qPK0SbXDO
         vezuNvEORVtK+vgckfj7CKDqIH7cfcqfKCH4HA02DZ2Ol7ee7jlPeA3xwRO5m0vF3tsA
         4jrx0wigOk9cNXXth+kmOCNMjMaW+bbZlC5nZrogjvkS766pPyj6er0u+GLwx0QMZmhX
         I3kcWSOYDru1V/7sBKlSRvG/2llRXd96LIN+K9+tVkCmBxR8f4E/dHiZAd17mNI+1oMh
         /Q4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809617; x=1797414417;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaOJnzefU3vrkpJOrVNDlYUSnhZ1o3vQ/3wOWaZrWYE=;
        b=kDPiYSwKVPxGyqE9hYUicr3e5Yrugk3So34y/2MCYO3YpsSPi9p3WdP7O7AGuZ/MGr
         CmEJXgZTS1x1Jdy+8bl6IDwJYi2zk8/qbaIVYYCjRXuJZbzT3o0ZO7Ch7X2TsKIEu5HB
         FdkA9dUsyvy+RHWUhWpHKaKCEjoixX4KZSGBFyF8G3QOsDNpE9WYM2u+VvT90om5LwDn
         F2Ba3sA4oZtUlOW4/QXvvbjtUeNkmGSHpYeRQpAex3gYLAdh951zJxpD1DSU6SGnpxsf
         gQFtMty5dlxIAWPp5VgeAeUoMq7QSRej2K54j2B2wPLodxKvNIVu3yQrTal8pK8rH/uQ
         HyfA==
X-Forwarded-Encrypted: i=1; AL+hErGeUSRROW38IEvTUi1qTttzCRCiHvWJktoJ/YB5lVr0ee84oTrUMLXk7T7R5nSO9l3IyZmdkT6kahbZIc+LkAY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ag0O5SiVYDt51QfH6pxmkV2jWoBodL6t6TrIDRPa9/w2hC+TK
	Fq7SSv8RA+xt8lttDl6l+kSFvbHosFjhEDLd0zj83xDwU2CieM92ONgLtj1v0aDWAKiVlhaej1w
	xgqNGRFTwUE/yNrc+6cY+0xz/DQi3t8ZC4V4oTBdX738GyazUc5pUg3P9/EL8VvTjBCUrVA==
X-Gm-Gg: AZFdTZcNAMsgIhgZ8+Wi7VuoPhtt9m/aaaSx7mp9BkGTOmi1q0tEP/yIo+poW+FF0x2
	tJy1OPVNZyys6ikZJ6d2hZTUQMuxr7hur7sQ41cco6YBtjts2ubwhZTh8+gcMtN+eQZ94qhiAL2
	n0p5qVb3RM6A4ra22Q1AJTNs2LvBrq0E5lE5eCT8KzQxNYrCJmvV/e55/LxlaPyPZ3Cyy0WQsF3
	U2wbq2WFDIMUYPyQszWpevGKCB6KccpDgLK2gPXP7PegToTJko+e+y2TZG8lRn1X5jQxsZl3B9p
	5ylAfWuwSdDK3VoPqUc5MSJcjMtl8WHFg9n8jo4FSr2bHxEu5jVyvUfACMk8lg8qJ+8pjKfPrMd
	MG1eQ6qc0ZSZIGEJvkbvBBSTr3RrPfGTxmE58VkvUkRAbQb9SWMUVbaLSe9gozG2im90OV8YtM0
	Ua/73kQ8sh3S8msZFFr+XwI821UVT2W99jKh4TFLtVUys=
X-Received: by 2002:a05:600c:314a:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bc0ed14a72mr39302005e9.5.1796809616751;
        Wed, 09 Dec 2026 01:46:56 -0800 (PST)
X-Received: by 2002:a05:600c:314a:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bc0ed14a72mr39301495e9.5.1796809616252;
        Wed, 09 Dec 2026 01:46:56 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad07bsm18713655e9.13.2026.12.09.01.46.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:46:55 -0800 (PST)
Message-ID: <b36ccb58-1fa7-4c06-813d-54aff955586b@redhat.com>
Date: Wed, 9 Dec 2026 10:46:54 +0100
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
Subject: Re: [PATCH net-next v3 5/5] selftests: net: add a scale test for LISP
To: Vincent Jardin <vjardin@free.fr>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Donald Hunter <donald.hunter@gmail.com>,
 Nicolas Dichtel <nicolas.dichtel@6wind.com>, Simon Horman
 <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Danielle Ratson <danieller@nvidia.com>, Willem de Bruijn <willemb@google.com>
References: <20261202-for-upstream-lisp-v1-v3-0-5106ead913fd@free.fr>
 <20261202-for-upstream-lisp-v1-v3-5-5106ead913fd@free.fr>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202-for-upstream-lisp-v1-v3-5-5106ead913fd@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 15:16, Vincent Jardin wrote:
> Scenario: an xTR with the mappings of many remote sites on one LISP
> device.
> 1 nexthop per site, half of them with an IPv4 RLOC and half with an
> IPv6 one, and 4 routes per site, 2 IPv4 and 2 IPv6 EID prefixes.
> 
> Another xTR stands for all the sites.
> 
> Signed-off-by: Vincent Jardin <vjardin@free.fr>
This looks quite resources-intensive. Do you have any numbers handy
on the expected run-time? We should be careful when adding new
large items to the CI.

Thanks,

Paolo
