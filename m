Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967671;
	b=hkPVbLuCf7sdNFoPCUU4ZStYTppVjFHhdZ6iLjDqVT6uD4YXbm22TNJn3QKX43R3qaT9
	 pZ7i1CAqlX47koWWZRmbF5p2p9vooGnrbex2eZ6vrxEuOAEWyF3L75ogmuCIrLE2ASI2x
	 aUJFPtwDMog4dNxfHj5lBCnjiObnJN0YSVnCDbjAu9+UkI5nycDwiPGctwFvKXsr3tNBs
	 aHuaK+384LDJZDlXn6e2+Qz4uuNTFGZxn6YlgT2+1JIyjI+xmu7jrq9snicniyIsKmpVr
	 99ydCOxK7V1GzC73KUMrE7jsfZm5ZWRNDXeMqef6h6sRr162Esis3zS1bWHYqO/ysJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967671;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=R9v/DduZiMbWEzWUf63xKZB74uxjmVdYoV87cgE7ASE=;
	b=ja1hg3w0QN9JoqYC8SbQyFSd1DLyiMPEOrrPyTwWCm8W2qy6fuNyGBdSVKpHTmemRtur
	 YoC/06NCCP15yKLoCUlPs0qnKGfy1EJhspPhmfHHiMOeXWvMQwmP7d/GoOhrvyuHnenGh
	 lL/3PmhvWx4Bx38mqaNoi7XAvtmVEHF8Y39uAHAo3/7qO5JjCosSBN2SSGFFXhZPjZaIc
	 cPYoRgkqlhnNdo2stiPWJuF1mhrS31N+/L306P964ImxvJ3j1IUqrRFisDhvfaskUQwiw
	 iWW0Bi+WPjROaQj7f4DfB+4i9Y4gEYZav8BY57H+FYWRTi4MP8u/IZwMkjWo9a3HtDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzOIB+Dm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5448B606A31A;
	Tue, 22 Dec 2026 19:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzOIB+Dm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4EE41F000DA;
	Tue, 22 Dec 2026 19:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967671;
	bh=R9v/DduZiMbWEzWUf63xKZB74uxjmVdYoV87cgE7ASE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dzOIB+DmNatnbceb24SlnBi8sjlqgbd71jX+cY0osuV2A3S6sZ3CL7FtG43CiLGIH
	 F7ZDRuiDEB6jAoXwoS/O+O30iRJKG+gsFqWYFXF1pDFC5rOePVTzBAF8LZUDhTJsbp
	 Q1v+Y29f12RTA+Vc4+w8WpAp7QpZii3arimuKNuV5SM4J8uCKAOW1Aumemi5BTGDAE
	 eO/03NnSM5btC2PlLrnMZ0UdBKPIyDc/K2vP5VeQCz6aMSoO3OkJBkexVQFl4gfaTU
	 T5G7tzSLn7R0uV+0Xq+T1nhTcZ7wfxnRplP0Vr1636bCJRcdKC65cVnFu5hIUFVfOZ
	 14FADZrr1MWUA==
Date: Tue, 22 Dec 2026 11:27:49 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yunzhi Ke <1578597627@qq.com>
Cc: Andrea Mayer <andrea.mayer@uniroma2.it>, David Ahern
 <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Shuah Khan
 <shuah@kernel.org>, Simon Horman <horms@kernel.org>, Stefano Salsano
 <stefano.salsano@uniroma2.it>, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 2/2] selftests: net: add SRv6 HMAC validation
 test
Message-ID: <20261222112749.6fd4aaf4@kernel.org>
In-Reply-To: <20261222112609.264ccfa0@kernel.org>
References: <20261221082818.221-1-trueringeni@gmail.com>
	<tencent_3EEC101CD59C1302E39A86093FF8028DEE08@qq.com>
	<20261222112609.264ccfa0@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 11:26:09 -0800 Jakub Kicinski wrote:
> On Mon, 21 Dec 2026 16:58:10 +0800 Yunzhi Ke wrote:
> > Add a self-contained test for the SRv6 HMAC receive path. It uses
> > iproute2 and the Python 3 standard library only; no scapy or other
> > third-party module, and no tcpdump.  
> 
> this test hangs.
> 
> It also looks atrocious. Inline Python is not allowed.

Hang is probably due to missing config option in selftests' config:
# CONFIG_IPV6_SEG6_HMAC is not set
