Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497615;
	b=SZ5rB6wlmGKUj9LSI3LQDPQ5xsYGuDHDua7oJv8bXoN5/nFfNBPMhFgCG+JOkRAj/w0T
	 xljiY6y369v8wlxmb3xrnBHtCeKLeR9QpGs+3ZavjXd7rfjzm+PECdsiSeBI28Wk4katy
	 aNV7sX/FW3EhDZbd7YRhWfUIRndpD/n/3eANtDWTcCzsod/amT1jZ2/+8FlFpuqXpL3Qf
	 lC57ePnmT9GCIBsFQQLUN4LZfKswj6ylywHMDwwWox1tRMHhBR2fk467u98ylZsLw/Uwo
	 C4dG2MUHykM/wC8l2fF1G8222jLf5H8OlJ9C1oWJwDeLfff6/qqvLjQ+6UwZU4FEAvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iPyQl0+74qk/y2559BLR/8AGHsnzXwCyF550wbO+rAI=;
	b=uJ0dNyVY+bXNvbRd7YgCNYNfWiUSGgCVZtL6b92ID+aWg17ldRC4DVKvjQ0FOQHgxSZt
	 RI9wmXGy9cW4HVZE6l1Gtlj2DQbTCmrSGqkUUkKVty1g4rBnOMjUldZin/JhBGqMAKVHH
	 xQbqgw/murYPs6v07OMdHiX1J+G//UH38/0wnazpbric/bwN1v5Xlygjj5ol6zC5d+2uC
	 nK/VX2IYiVn/298pyXDMJJn1z9U2xoKq0P/BzHSGXE5WhBcyogdIN96PsY6cp6C3lKF+5
	 rMxKD8aYPIx2BXVaTSIupx3YIH4ROYuW4eWx3nCKpBb/IC4m+soan0s3f0iv22upcvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector2 header.b=RuBrc06J;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B04F606A335;
	Mon, 28 Dec 2026 22:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B04F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector2 header.b=RuBrc06J
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xiJNo-008CiU-7P; Mon, 28 Dec 2026 23:40:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector2; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=iPyQl0+74qk/y2559BLR/8AGHsnzXwCyF550wbO+rAI=; b=RuBrc06J7/dDq+5nR3nteuuAZD
	NZlQMMJcodIzq60dlpSOpWTaCmZ1pE0/F0JkqQmFt9kt3+sU9n7uu+U0Dp0RCzQnfNpjWsDTk5mO8
	iFWKQXg8aMIWPWlb2fw8p+k+KMQ6JRb983tS7pjMCDL1J7l59cN8L30nGD7Wyx5qXhGaCyDf8AHQw
	HjFq0v8w+sCxz/v9VJSu8Dv2t19ykX+qX5pDAg63xWni2HPAGBm35OEEsWiKI+jwcKO1AgTHaFa3q
	fGhzbAP0QK+HJeJtGS4EOIMVQlQDSycJviDWC+0jZ5EivDQGRBU/Vd+6OhDtkkslfbVM03rQApONX
	lA8GIyvQ==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xiJNh-00015m-Mq; Mon, 28 Dec 2026 23:39:53 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xiJNY-004bif-Kt;
	Mon, 28 Dec 2026 23:39:44 +0100
Message-ID: <46bfbb00-f9db-4f55-bcca-fb290f45995a@rbox.co>
Date: Mon, 28 Dec 2026 23:39:35 +0100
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
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net v2 0/5] vsock: fix loopback ns local-mode SEQPACKET
 permission
To: Stefano Garzarella <sgarzare@redhat.com>,
 Bobby Eshleman <bobbyeshleman@meta.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
Content-Language: pl-PL, en-GB
In-Reply-To: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 22:33, Michal Luczaj wrote:
> Local-mode same-ns loopback SEQPACKET should be allowed.
> 
> Extend vsock/vmtest.sh to check SEQPACKET connectivity as well.

Series appears to have been dropped from Suie and PW. Is there something I
need to address?

thanks,
Michal

