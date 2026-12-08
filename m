Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743180;
	b=Ax4oLwjrIvCEyFg+GFyPUyzbw+0W3OJ/gYt3tmrPcYMWbjTpLkLWXnp6odH66Sykti+9
	 aKyxEOJeeurNqkcm3tegmeKhkUol9scVI7g30waw7AMzAqI8uMYRbqsYq7DnL/T2jVNUu
	 SwiIT9MJjFOkMOcTVzH7zPudZYWYgK0+CXUNoH+KdDhjy2L8XE7k9qJNSbB+o0PPyQtul
	 IXmSi6Sg9gPRbPZj2Jw9W73/7J4Ioh+0T9FwSpxZjR6Ruk9+y2GODixbhT06rr3VpMDOL
	 oHf51E9mJw3lwE7V6CH7USqTq4yp+65LNUNMb5T0S89jyBREVd74G93KdwSgcS9GXMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zeoWp4BIE0GhsjEEHOz8MO1h6JZX2sredHwgmzzIyEg=;
	b=J8YQD7jBX09Z+HTFLPWM2UYhpBLMES6OhNid6FKehLAX5rDwTlHmx1g57Y0mYJZtiHWI
	 EXHAWfCJcGrC3685frQ3/FuNros2ex4DG0i9YaLo6JJ770E0wEccczlLGAWVFiM/pjTw8
	 AHXZ5WaS7FNTCnlut1fFegAFclSbv128z5zu83lq5PDxfYkchzXCDH4Nawp9uQLbFgED1
	 Sv2Oj7Rv8ob2tea3u0Ci9Weh9LhxhQEQrbzBHuDVg6243UauICcPhrIJl2Xzi4KFes3W6
	 SnVQ7CysiJEcV3rkiSW7RuSpbbP3ZCyngn8ZARFSIxNq+B9/pkWKh+OAoEufM93yNPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21CF606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 15:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B21CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-387486ad5abso8404121eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 07:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796743174; x=1797347974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zeoWp4BIE0GhsjEEHOz8MO1h6JZX2sredHwgmzzIyEg=;
        b=swVjgWpNybSMYqH5+g6vbYkmlDexyNWWSndeQS2hRbiNwLJ8JWXw18lY8CwRHXeOqZ
         8Wkv1ckBGygEJcf0PBIhTPsCbuGG3IrdEY9jMf/k/db4WmJWR/t/KmRSodHxQ9RW3d1E
         fH7w4vgUOZlVclwu/FyNt/MwX3m07bVCOqgBfr6YmNGjU7cctd93RULvcBnKQ2ToN8nz
         imnQbVyKZ5PbgoPBgpQOD+4KGluEL2vVbC5U+UZbI3wZ/oa69h5vwlPEG4aJT7NIb+Pe
         yRmboNq4wZ5ue1UmdGmnypXyTzpkeImTjgC4j2G3IQM2pn/m3mdrtpJ9OwHmEEq4jN8H
         fqBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743174; x=1797347974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zeoWp4BIE0GhsjEEHOz8MO1h6JZX2sredHwgmzzIyEg=;
        b=HQ0QUiAMUzbqh1iblP53v7p3Vs68PZwcF8xYzIJvxa9jqRv+K0jxkSbF/ADPYMWPZD
         XPTh0hYxxgYqiFkpNWFTsCQb5P7YhEloV2R8aUfvAjcc1VyBM5vUYlLaA6t4RlIno48X
         04x4NqJ+Hy1np9D0lYKmKe1pvIie9rP7w8P9mgiq+MgXpwwmOTpqW7AdQrans89d5Hez
         OOsD9eNQptZmr3dVE39Q7rPTn4mgEuzu2VRekBTYeXxMlxiU9U7ZavIhW78SBjSX9n29
         VzWMBGidv0TVq+iVYXuqhSBBSlqBfm74vS3HgX41uy6114owQGuX3Nn4BnLIkVSRYS0K
         +fWQ==
X-Forwarded-Encrypted: i=1; AL+hErGgUt0ZE3Z6kjWQeATAi4bujNQkyM2PLC5erbgZGau+Oo0zyitqUbGSfeaPIaC1Vz7YS6RpEf/R9ZdetlYlsgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwwRFtOsEk16OrUwWs88e8mr9PxvxNNyVO1dtvHIPAH42BrUEp
	DyZIeyPwQjK3pZOiZ51U74d+9b79thqo4LuIn9JsBrNeQE3hoGpivezEGFfAB7fGhTI9IgXxkr3
	vbK6Dz4B50WCUeS3TrYSC55xtCRtAygPrAO3l
X-Gm-Gg: AZFdTZd5XCQ/1wJO6GEQwvnoPCiMcWRD1HUUKXU4m7mwlt8bRa1WXiEGs7hfTcfUNxe
	hGzVtgw5riNfMbAHKramImw+fkcjE4VuE0eqdmRsDZCUk2LH3UEfBXoxKiE5UoOevFL2NVUgP7F
	urgzom/l+LGTP6nI+jIAlju9t0U1Dwj2VkDjMOmUg7OUNruTfIOWw1mPDgY4Kqj8A99Shi/bT3N
	kd+b1Ag21KK4btKgbtY7g2OHK1ZOMLhwwW8kg0u/V+9w/fQJf62jMrhE2m9e6BWfqISHqm3mmoO
	9aAySj2iiaty2UvYCUQj/gov9h5j3N/ZYt1pu5fUHNzrm13hGY7DgFwb7ALKqw83Bb+xWu+2gR3
	KZpOErJ3dEudXL55U0FcNTkN9pzE7E5B/fVXJAyQ=
X-Received: by 2002:a05:7300:d0b0:b0:386:b494:864e with SMTP id 5a478bee46e88-3875218f964mr13299189eec.15.1796743173389;
        Tue, 08 Dec 2026 07:19:33 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38752205499sm2265121eec.25.2026.12.08.07.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:19:33 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id D41DD34028F;
	Tue,  8 Dec 2026 07:19:32 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: idosch@nvidia.com
Cc: leon@kernel.org,
	jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] ipv6: Use the selected nexthop for source address selection
Date: Tue,  8 Dec 2026 15:19:32 +0000
Message-ID: <20261208151932.2667279-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208144734.GA1087364@shredder>
References: <20261208144734.GA1087364@shredder>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Ido,

> I have a patchset that solves related problems with nexthop objects and
> it can solve this problem as a follow-up. My preference would be for you
> to send the RDMA patch to the RDMA tree - unless the RDMA maintainers
> prefer to wait - while I solve these problems in net-next (these aren't
> regressions, always broken).

That sounds good. I'll drop this patch and the selftest, and send v3
with only the RDMA patch, pointing at this message for the IPv6 part.
The selftest in 2/3 is yours to take if it's useful for the follow-up.

Thanks,
Tim
