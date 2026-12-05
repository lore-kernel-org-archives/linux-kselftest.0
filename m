Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796429726;
	b=IM/vTnnELUw6lD+Jv14i8GvMYSyUYXRbcn87vPHHBqV4qUAafHV8A+GwQeZOKhUiWYXc
	 AC4SQwbPdBuunwBLL3TBDPIP3kbbRZqkHluJZ/YNqChRxwbZKPnqHNEUo1EV8b0BKbfko
	 Uq8Dl6LbT+8DQPV6siYZyckXfR9ILZUWVMmu3dSq+bEgbEnXV5Dr2Jk4SsY99yq+ncuTg
	 AKBC30l4s/IBMOMqB+CXOUuQ0WnuRs/OTI7lv4C4XmlNR0GrswqeA0j+2N77BlJ1VLgJw
	 lVcJrKzFMgoZX0IP9VTxw/A4sTbEgf/j98zddQ+24TJi2Weqw6QKUjrGJSEJBnu4lww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796429726;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tbXUgAYnOo6SLib3DfIqMtaFIxfsEmACkGJUhnvijqM=;
	b=1CFhDzxlky7IGLi4v+UaVa3vyz/pBgg3e7X7XI3qQzdOmldvYPE7pKTjJQ9g1t9H53Va
	 CO2q9eOaZiffi4SwX3nDWOON9Z5mTrnrHcpq/kSjFqydTDMYuc6m/Fz082uR8YVtpElEK
	 EqspgtJ33OEQ59LM2Kbx1nwvjyd4TLpybnJ8M32n42kOzCoiI/DHi72hms74TfY1PC8KI
	 a8gx1LueUnMVQ+D37SbZxgHES3hfH/t5MNTG6et1xb2G8tA2tdK+JljZrlTcWigF9/6A3
	 VyMX4+Frl6D7potnxS4ANzhW6f3RvQtGg2/zyP+GGaSob2r91lVI/rdHCXTFuuUnK5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXh8fQCy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E01606A32C;
	Sat,  5 Dec 2026 00:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXh8fQCy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E036D1F0092B;
	Sat,  5 Dec 2026 00:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796429726;
	bh=tbXUgAYnOo6SLib3DfIqMtaFIxfsEmACkGJUhnvijqM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OXh8fQCyen1QhHFLfNb0etiYowT2AybbmEaNTb5OrYg2nVj+VnzISqYLuplYERgkR
	 TC43g8OiXnBs4rn8vX3anDST3s/0K0it/Mq7yhIg6NR0iMtu0Oq9B+jcev6PeTidYG
	 eNZAAxkkih3sabm2FTJorcRBL321sncCy/xI8JtAlcNU7B/rlAg06z+OmpWNY2dxF7
	 wTtKaaK2TeS5lf1cLZAxo2p+nkEamuF7Dxqvsx+OMjp1FsvATbHzKWmibAI13BE6oO
	 nSBsEL3BeO+P6/AYqz6S2zdxj8W85hJgVVZU19uE75FaaEp+4r9lcl2N5a0h0x1ae5
	 pdiLDPeKa5sXA==
Subject: Re: [PATCH net-next 01/11] selftests: drv-net: Iperf3Runner: Support
 UDP and server side results
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 05 Dec 2026 00:15:25 +0000
Message-ID: <179642972545.3146.10099472708352962831@kernel.org>
In-Reply-To: <20261204000521.3396802-2-mohsin.bashr@gmail.com>
References: <20261204000521.3396802-2-mohsin.bashr@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The Signed-off-by chain does not match the commit author.

--

selftests: drv-net: Iperf3Runner: Support UDP and server side results

This commit lets Iperf3Runner print server side results as JSON, and adds
udp_mbit, length and omit options so the client can send UDP at a set rate.
The defaults leave the existing command lines unchanged. start_server() now
also stops the server if it does not start listening in time.

> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Mohsin Bashir <hmohsin@meta.com>

[Severity: Low]
Does the Signed-off-by chain match the authorship here? The author is
Mohsin Bashir, but the first Signed-off-by is Jakub Kicinski. There is no
Co-developed-by tag for Jakub and no From: line in the body.

Documentation/process/submitting-patches.rst treats the first Signed-off-by
as the original author. Read that way, these trailers say Jakub wrote the
patch, while the author field credits Mohsin.

If Jakub is the author, could the author be set to him with a From: line?
If you both wrote it, could "Co-developed-by: Jakub Kicinski
<kuba@kernel.org>" go just before Jakub's Signed-off-by? In both cases,
Mohsin's Signed-off-by as the submitter stays last.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204000521.3396802-1-mohsin.bashr%40gmail.com
