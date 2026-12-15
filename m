Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342732;
	b=PA6yuqSdRGSwf5h99JBRXhcloHkb3o0LRk/RGP8SsPJ2wcykYAk2jgxaWn+RGO9HNqyX
	 A+srIb/L9ZRlc8yZ5gvSz0Ona7aKfX1l3T6jw6YXbGvTBtEFWosh2cLtg5fDKeciTWiDe
	 rY6D9nReiI9RjANHdyZPyAcSFRT6KBCCX1udSRl4SUAy+3V+MZwSXD8ZlthiQ9ZQECVJ5
	 6XIrt32QxauvHp9275RUYtgcO657TiO/+T70jazDPboKcjrOU/hinaKwpjZtqZO67z6pP
	 rYsRnBlNI2AMkS3uPzaYoLXm/xkNsZKYmDOWNX2NhcmR3ZG8Kz2Lj/lIR5RbLEGR7SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342732;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=I4sfY0UcOgcqM0tsfCEaMP/8yyIQ4FBKhyuH1NMwH5k=;
	b=iTdU4qkAoxpnzZw+fVNmAI/0G9Umf+MKuy3BJqZQPqCVmFcyxI5BayOcuIAJhj02slqm
	 iX0QC6nx7fid41NSAmda1Jlx7GJCMm4DnN/02GBD+ATJXobc+vA7PELzqCZc7WszQ8OM7
	 vxYvq4p4GKU/l9OrX/zEk0iIPd/JUROKn5bBx+q1kkhli+dUvXefiU286qnGULHYvGZ7H
	 dIfgDlwcRWMzF0zULuuodjZoC0dEz3+GF6mJiRPmTzus9CWtYe8mNgx0tsv2US00yyoef
	 +aqmQmvlyE1aVrwB33oGDQim34wQ5hX5AAg/cZUUdVZFU/GxCQ4Tya45gY9ALOtT8PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Ur0be5eE;
	arc=none smtp.remote-ip=212.27.42.6
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46186606A31D;
	Tue, 15 Dec 2026 13:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46186606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Ur0be5eE
Received: from L20747.iliad.fr (unknown [213.36.7.12])
	(Authenticated sender: vjardin@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id 46C03780331;
	Tue, 15 Dec 2026 14:51:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797342730;
	bh=I4sfY0UcOgcqM0tsfCEaMP/8yyIQ4FBKhyuH1NMwH5k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Ur0be5eEjq6T28Gn8f6Ye1/e3clNkg0dJYXSlgJSb6jA8tHcncDMEWQYlmYQnuiXg
	 nn4Jgwi5iJCAxmKmFgQ2djwFRho8XpUNAqJVKX8CeXY9rUJmxm3qGPk6EX/dVZJg/B
	 bCK671AwHcDChPh4Nt+JOngMonkJB78cAbTbP6N4CfmpTqLMtq1wkAKz6KQdIS5FQ1
	 kWZzAxodKUs5bMFe1xxRN5DjR+VFE34R3+hUFvwkiG2niQCacOJQ16BQARki137S3k
	 QET/ZDD6KSwukeodJmmZxE0dUkpXdgJfv2uzv9rliNK4YCzgU1wkr32bYxQ99Dzzr6
	 uckrke1zKGisg==
Date: Tue, 15 Dec 2026 14:51:56 +0100
From: Vincent Jardin <vjardin@free.fr>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 0/2] udp_tunnel: do not cache a route of another
 netns in tunnel metadata
Message-ID: <ayFF_AL_18rDm5He@L20747.iliad.fr>
References: <20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-0-99ce1c07e215@free.fr>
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
In-Reply-To: <20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-0-99ce1c07e215@free.fr>

Hi,

I will follow with v2 based on Sashiko's comments.

pw-bot: changes-requested
