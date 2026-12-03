Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.205.69.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311428;
	b=RlqKdXSn9Ur4ZBSyLTciBKXI1ZMDLgtINW+EyoJ9vbLwLmQcR3c9rMoB47WOHWZQphR1
	 GCdi8jpHziXi2Mxsp6ApWnPyzL3U3RaIvSWGNJin4eHx7zl06w7a+IdVP8NhO/IydvTpf
	 /X1NGM2rtyXEf/UY1Y31fJOc3XTnTZTZjQSZ9hwcEZgxZp2CC4clSFOmt0lBMnde0XPWk
	 C3joIN5nTwgMn7peikINQCeC8RmBoruK8RxKhJb4jsEJbfJJP4N+kXFHQDI0o3rKPT+DQ
	 rPLDDqnvciq2rWlnePFkXn45mV0zIFt9J7dbkJrVIklzmhVe25XNcJJ9PMJAPkZk/8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311428;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Feedback-ID;
	bh=h5iQdBD33hjc7k+aWDyCbqAF6jZ4IJHrU6opoDrCd6E=;
	b=M3vGlayUiua0Ud60IAZgFupHd+wnW+Yh06B+npNVuN88uY77JmNH+TShyWyeTb+qLwjZ
	 rnaPQKmBpIbgx0oL6uXBAMj/17z0D4hJH/AdztA/LnnSkOn3QT/jkTg5+XivS8+4b4vgn
	 26Nfhrfmef3lWuqR+Hbq2H82gA3JMbyhxD2yYzkpSsFXDCkCa++T9Uwr66SWnh9lPwc6S
	 6WZ9FSyos6cuykdU4YS0dZBX22r2Hesdc3dWEj5HOzDgGPV6KwYRTKH7zdVEWis471Tvb
	 JkI4cepqc52EFoycrN5wZeAM+5us2CLvw7tgPW50prDir3LIL0PiNN1NBxglz9ZdfyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=well-founded.dev;
	spf=pass smtp.mailfrom=well-founded.dev;
	dkim=pass header.d=well-founded.dev header.i=@well-founded.dev header.a=rsa-sha256 header.s=s1 header.b=M8ATg7ae;
	arc=none smtp.remote-ip=185.205.69.214
Received: from mail.w14.tutanota.de (mail.w14.tutanota.de [185.205.69.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22A2606A322
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 15:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A22A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=well-founded.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=well-founded.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=well-founded.dev header.i=@well-founded.dev header.a=rsa-sha256 header.s=s1 header.b=M8ATg7ae
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
	by mail.w14.tutanota.de (Postfix) with ESMTP id 1C1091B67FB79
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 16:23:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796311425;
	s=s1; d=well-founded.dev;
	h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Cc:Date:Date:In-Reply-To:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:References:Sender:Feedback-ID;
	bh=h5iQdBD33hjc7k+aWDyCbqAF6jZ4IJHrU6opoDrCd6E=;
	b=M8ATg7aeD+xTnlACYwCvYbPvLh4pX7pLXw3akIse0KRuHyWWKMYy1LlwTKxWZfGr
	TyDIMT9NFGKkZGmcJcWTk8khDd+WgFb3hXIQoEldG+TXMfpFbuj2NWKXg1v7J4TqYLm
	H6FpVgAhYsaWRgZdeEI5Smtyn4HO+c4z4J/GI2wkLYPtynakrWpknBBiScUuV1GyYRS
	5LeiousM9NeKveo8UrKYWiTGkFbK5ACVWbE0I3sb73i8+jEWl5r3IvuMOsd8Ejl4APu
	wPIcGBD/g3q9P28ms0jOafg7mxVai09gKilvToeYsvA3jXWLlYTjC1rx90aNmbJd13E
	fqVMuUFgSw==
Date: Thu, 3 Dec 2026 16:23:45 +0100 (CET)
From: Ramses <ramses@well-founded.dev>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Jiri Bohac <jbohac@suse.cz>, Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Netdev <netdev@vger.kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Kselftest <linux-kselftest@vger.kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Shuah Khan <shuah@kernel.org>
Message-ID: <P7wVDQe--F-9@well-founded.dev>
In-Reply-To: <axDgWrEy4NTneD4l@fedora>
References: <20261201-bonding-arp-reseed-v1-0-984d4a3991cb@well-founded.dev> <20261201-bonding-arp-reseed-v1-2-984d4a3991cb@well-founded.dev> <axDgWrEy4NTneD4l@fedora>
Subject: Re: [PATCH net-next 2/2] selftests: bonding: test that the ARP
 monitor keeps UP slaves when it starts
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Feedback-ID: 0163e381fa67fa966160938ffa017803050e57578bb1735d37cd25d20463a96a9bb3a550250bbc5eaa94bfdfd8cf3defcf1aa43859ae980630826bb8230f264e7f:015d0a5cb0e8a5f43808ced771848fee1ff9468754da0ce49deb9d950ebf71ac5c39d599abc252e5d539386e4b7fbcbac6:tutamail

> Since we don't need the NUM_NETIFS, there is no need to call setup_wait.
> With that, we can include net/lib.sh directly, and remove the
> REQUIRE_MZ/NUM_NETIFS setting.

Thanks, done in v2.

