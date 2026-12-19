Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714844;
	b=o1x6Hhjav4KQRZZ+9+7C82hkotCWNTNppLGU0cOt9k2seO5hAvi8vRiooZ1s/p49c0gA
	 zx6mllALEML6pAY4MKYfGK8aONzurYGm+L98Lmeu8D1G+xyFkgMsf9ACwBb42Y3J5OHkU
	 64oAxf1dzl0cY5TWuKtoDYJeR4aMcaAAVZia+wv/jwlUC4skc/G5X/Fnio6CAbfFF1Lpo
	 vLmj4p60fqrnacMQ9iUkcBoAvs1Xdsu20N/lOlbKGnlH2TPwLi4hj97FcM4TtBUDDq6VR
	 Nd4TlR/4Q3p/ylMnjMQ/ot38oKBXv4+kNghP3P/mQ8wm7JQA7eOToM1kDwmw5nPxTIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714844;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xcde/z9+tZm4ROmdnqvXggRrckUFEojBmGZWiaYwrCk=;
	b=gk8gfWtBWg/A2nPjd3r6+S+HE/snwc03r3nSmqJmKaQl/i2dAiSWrBwNZzU+Tg42nKei
	 BqNyk97ZUDYiOE1wHjJcFBmsy7+8XCtTGcIuSwWvgnpK9KppFApy2CloPxgk3LjmG0u1x
	 AH637PyeaRfNzj+JhjscWJw93vTsmeLGusTxpIEpBiDl/m+et4s0PAMSQDz9L6Y3UIEF/
	 lLmG5trkwJlsLMi8PB7dxTc1GSXyoWcaV5psVQMYe3/tqzm3RwhnEJtE26yPQo9GbTU7f
	 znfiC6lR3JoJESmzVfgMaPDu8QDO5B3kNxEk6b1OAjKj6ZP3ep3DW43vuNVs76MvkRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5LNdgyY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5095606A32F;
	Sat, 19 Dec 2026 21:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5LNdgyY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 298081F000D9;
	Sat, 19 Dec 2026 21:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797714844;
	bh=Xcde/z9+tZm4ROmdnqvXggRrckUFEojBmGZWiaYwrCk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=g5LNdgyYkNId80+xopZ+0kv0qYba9WaI9QRg22t15idvXulyBTLelBIFcfatVnJfs
	 kUZILrBqHD6bPAfCn6Va1gyKxjx8of7Nh6Zudoj4PTVE/Y39ciIp6JJ/kBXH5DHBPM
	 8ORiqNhqi6jZeSr3LHl4rPh7DCCw36XCvvzgvZsPMax3ym11QpwT9lQ7oS2wnpI7s+
	 42wl9/sK64ELyrkwpkl2OKjACxa49slpYD7eKXjNFTSOliV5XJwDsqjhkLtkJnxHQR
	 Vq/oBe0Ydts60Qv6HJoaXiSy/vQY47MxsSbE7qXAKTuiyTYa72RNfeUPkf5d7XbmEM
	 4+vUcdEQU9AGQ==
Date: Sat, 19 Dec 2026 13:14:03 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Satish Kharat <satishkh@cisco.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Willem de Bruijn
 <willemb@google.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Sesidhar Baddela <sebaddel@cisco.com>, Aravind Dhanasekaran
 <aradhana@cisco.com>, Reese Faucette <rfaucett@cisco.com>, Stanislav
 Fomichev <sdf@fomichev.me>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v7 00/10] enic: add V2 VF receive control over
 MBOX
Message-ID: <20261219131403.10853f73@kernel.org>
In-Reply-To: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc@cisco.com>
References: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc@cisco.com>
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

On Sun, 13 Dec 2026 08:32:22 -0800 Satish Kharat wrote:
> An ENIC V2 VF relies on the PF for its station address and receive
> filters. Add VF mailbox support for the station address, secondary
> address lists and packet-filter modes. Serialize VF requests around
> the single expected reply slot and recover the mailbox when the VF
> can no longer establish the PF's state.

no longer applies + same of the sashiko reports look valid
please note that net-next is closed until Jan 4th
-- 
pw-bot: cr
