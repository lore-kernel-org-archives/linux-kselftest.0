Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930957;
	b=ZSXH9NDHsphkFZQQUJP8V4z5EluXbNi7eSf1lHcicGVkpQHZ3iSyWK1hCvP0AsQ60IUS
	 D0ESH9cCM7SVCFC0J/nexaaDtia1h8BY/5Jto7DzB0vX36wTSrG4mdG5KO+I/K8rYRvU7
	 HPKEcOCZwqSpUzb2Sk7KtBVhi+6LFHovcHdxv+LtBYsTTQXDKdk9GB2rQQ8l7FIRdN3+j
	 BbhhWfdR4ms7X7X+cejFKgDJRadNZhg3DesoyZCHS2dliV6SPfLE4rX894jiNMToRfoN9
	 r7E6eXEjYTHIH+kes/yBjx0oO5pdp+zi73/q7aZhsvfu1timLdn8u45RUsDD3nnDd6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=mkM8rvl+ftkRlMmwtPAQ7IeNzjKVZIusJG5RaHZbD90=;
	b=ufjkzCjHzo3mmsjqQqazdJF/qeoCUpCZq6CoPBljg3BCooxZE2bvM6pTSp4rRpC0ISZ1
	 q/3puw7VNl7rpoWvyPux5aiRg44LbKX92oZCZ+3oxLop1RTbqqDvKAc1M/2aRn2bhsPMO
	 U1wtdJ6xGnxzCwgC7+UKNa9/VDmVvvOJzR+FvUp7PCkH7HhYq9oiKChVOXny/8sxNJs0I
	 nr7TculRywatCOorh9tBz5B6v4NysbygfAMNiLwYAqaSo1nkotj+WOrf0oAt/+hYbORC4
	 a9IS36qjm1zeykaBOKd3AcaY6Gv94HxgweLGqWvbHwhlSoWk4Xr3MboQkFzjwfqp5WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZKHDD9Wj;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27675606A336
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 09:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27675606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZKHDD9Wj
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4a41f46d629so547918b6e.3
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 01:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797930956; x=1798535756; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mkM8rvl+ftkRlMmwtPAQ7IeNzjKVZIusJG5RaHZbD90=;
        b=ZKHDD9Wj5yndgh+YANg7hhECplYBEBNSw0HwhcPAegvRdDukOdqVHWYqsSdSObsj9i
         1+bqcjmy1IrwnXp0fX1/sABD4+qlft4nCnRH1BedERJEgsDzL3dfp8/QQR/bcduU83FI
         jCUCcptcSthYpxGBPlaMJeuFwJlP+0crv8PTtvuFixyK1YSl9xBRFgfqmwb32Sw68QxQ
         /kdojuwb3g3ZDHpdINWEIkN8rnsIK+9b+jN3ik0il8WbImhRUd5Sw5nB2MADb7xFVgQ0
         SPV9myzhzt1uChhrPRdXWdjRcaqaKivPBPVJhTUOemVi6UcTkSFU01N3hn808zoY9C6y
         lMXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930956; x=1798535756;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mkM8rvl+ftkRlMmwtPAQ7IeNzjKVZIusJG5RaHZbD90=;
        b=160/h9wsbs0Dvf7/rDG3uKvUk97Nuk/IfCnm3eyOvi1rFOH9VLcNpSWbcOlU8DWflF
         QJX2nHNLTOqOL0mV+9U9t6c5DST/6sHYOrVu7C1+TjtU9XRLrblSTYa62u5oqwoecomL
         CNRswcKGT3LJN6k8pguV3GD7ZhC7yaxWpTBbCOdjFQQZMeTB7xexrYq9OgKBkdYbv2gX
         KquFqq4cosfnSGNAITsXdpL5itQkyzJH/epgSCTN2Jdyt/vPDc6NVvePWc9X9EaVEIrP
         0yVxdASsybYekVMFfRhtxjicXFL3RmzT0ye6Ri/UuXAwCRcZLYxJFPlZ5zFKKDXoGtVV
         0TTw==
X-Forwarded-Encrypted: i=1; AL+hErEyxxILwJdl/XUNz826BlYT5JgRRszzOuu/8gFmAv7oy1E/UzR/PXK5jC3k6f+DT4HrAwWq/FEL/PbwjtS0ojE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlg2ChQGTJYBpXBSkJE3JyEO4t4RKlzlQbHWSMZunMIEb0Kdsl
	dKVb6Chml6l3ezhCtNmC7sM6JC6Pc0vxph6WSLRBrxevzY8PMyJHO7UTgyFMoqCg33WfQgqrSsr
	tfqfS8G4ipkScL76jsQ==
X-Received: from jabay34.prod.google.com ([2002:a05:6638:4122:b0:624:e10c:c439])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2f18:b0:54f:c850:fa53 with SMTP id 5614622812f47-5899d7afa7emr1285781b6e.17.1797930955918;
 Tue, 22 Dec 2026 01:15:55 -0800 (PST)
Date: Tue, 22 Dec 2026 09:15:51 +0000
In-Reply-To: <179772738464.3147.14700195299737192752@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217063105.1117356-3-starchang@google.com> <179772738464.3147.14700195299737192752@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222091552.3736021-1-starchang@google.com>
Subject: Re: [PATCH net-next v9 2/2] selftests: net: Add arp_no_learn_l2_multicast
 test
From: Star Chang <starchang@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	dsahern@kernel.org, idosch@nvidia.com, andrew+netdev@lunn.ch, ja@ssi.bg, 
	donald.hunter@gmail.com, corbet@lwn.net, rdunlap@infradead.org, 
	skhan@linuxfoundation.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	starchang@google.com
Content-Type: text/plain; charset="UTF-8"

Thanks for the review. All three points are valid; v10 will address them
once net-next reopens for v7.6:

2/2 [Medium]: Agreed. v10 drops the arping dependency and uses a small
Python AF_PACKET helper instead, avoiding the iputils vs. Thomas Habets'
arping incompatibilities and checking send failures directly.

2/2 [Low]: v10 extends the selftest to cover L2 multicast frames
(PACKET_MULTICAST), conf/all (IN_DEV_ORCONF), IN_DEV_FORWARD + proxy_arp,
and pending INCOMPLETE entry resolution by broadcast vs. unicast
replies.

1/2 [Low]: v10 clarifies in Documentation/networking/ip-sysctl.rst that
the knob protects IPv4 (ARP) neighbour entries and does not cover IPv6
neighbour discovery (such as multicast Neighbor Solicitation with SLLAO).

pw-bot: cr
