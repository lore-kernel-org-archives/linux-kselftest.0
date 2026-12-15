Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342232;
	b=076W7syngNGv65bTJQCk7j+b5FPWsHtB3uvKcutdTMgJ0PWJT/MslR/KaMveU32COCai
	 vA94Q6mgTXWZcDIV7r7LnKXhetYIdZGGKFzzja3xgsQv4gJZrMyU1SUeNsaaKr+HC3EFB
	 MiYY5VgAMYc1pMDNUyNG4SFQsIa8Qkv9OirbdK8QGS7fIjvIIwNzeIS/rDJRhWYHrG6It
	 L03udJxeyiGS4RPefsqy4DPRd+W0Vfcd+GG/5idzNVuq4NEsjBr6TmGxCoedC1osyz/4A
	 h86ZiZHvPosbOUXlDLnxHbmPU0rBR+6RldTLSI4ZjzLn2qIpVJ3HpV0YuGkCj2ibZbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342232;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=qtE+EEbRq1h49Yq2LsQL35leoeZcHUrH/8g1NxhBMKs=;
	b=UEIlhB0+HSeLXyJgK73a1xYrr2tszGVD5Ce8KkzZyRSoXG4RAbTyohNSDoid7oB7hXYp
	 R6pym5wXDGDiuNB0QyMRKa3Z9sJ0HzYf/pz5oaWmrQk5Z3Vn3kzldLkh2O+tOisgo/IKB
	 GyVaJnAxEB41dopupY717PqgZ6r3r5J1y9BQeqvjAmG+PEu+mEFV83WiC7olky8a0jMuO
	 PYxWLbPLULwzUH9uVhDKFrtXunRbUCuh/Ynhh7ByyG+V/VRHc/g6ghkKkcVYwOoPBYFv3
	 Q29NqE+SDf31n0JCSz+8iS0eYoV5YPxUx9GiyxJadqbFMatYtdm7ZpZb0xbikzDX14g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=ngE8Y0oN;
	arc=none smtp.remote-ip=212.27.42.6
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67F5606A31D;
	Tue, 15 Dec 2026 13:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A67F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=ngE8Y0oN
Received: from L20747.iliad.local (unknown [213.36.7.12])
	(Authenticated sender: vjardin@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id B3AE7780513;
	Tue, 15 Dec 2026 14:43:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797342223;
	bh=qtE+EEbRq1h49Yq2LsQL35leoeZcHUrH/8g1NxhBMKs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ngE8Y0oNx2vD78vlOY4ID2cK2YE0n0JdySOVoh8Ixeo9cSsZggjwvoHyt/E/W70qy
	 zbxAWju7jZPV/Xmbv8IppCoyRRZnPNFkB+ps5+k4MkmSTwWZJvvt9v5QIqnpGgCVlN
	 nU7f4JHOKT9eEBrCwh4u8Qx0yVqSisECtJoRKc1yRgTx5lIqxJvTIF/M5ZlmWQq20Q
	 7wS8Ga+f8TNnA02BUlYnOGZMGFcgcp/tdbDzorzO31Zwov2wC7VAyYt0uTqu/tx3g0
	 2y8Wz30Vy8GrqLDbf6YxSjD/ldWG/AobYvvr56QoOYWv628ipWOCJpNt+tC31plugH
	 TzyWM8/Y2PXKQ==
Date: Tue, 15 Dec 2026 14:43:28 +0100
From: Vincent Jardin <vjardin@free.fr>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 0/2] ip_tunnel: add a dst cache to the ip6
 lwtunnel state
Message-ID: <ayFEAE2vc2yJbtGV@L20747.iliad.local>
References: <20261213-vj_ip6_tun_dst_cache_v1-v1-0-46cc060776f6@free.fr>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-vj_ip6_tun_dst_cache_v1-v1-0-46cc060776f6@free.fr>

Hi,

I'd like to withdrawn for now: a v2 will depend on a fix for net
that changes the same function, udp_tunnel6_dst_lookup(). I will rework
it.

pw-bot: changes-requested
