Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114310;
	b=qQ4TmgrWx64Vjr8zOp0efkBbTrg2RjWbdvn1tbMsNXkzrq5nnIUZ5ukmLTSwUljGqauu
	 XS/vrg9hY9Dt7mx+1JjqBnqWN9xqXeEncRxTu1ABl36lWdYh/G0FiHX7KZEByL2Fd+Ijm
	 SFx3hib+B4VHRE6CzFHKylwUMvSu5F9NH/qPLCF4p6IA4zl8kfJpIeLT45l+K2+mWbkVO
	 EXeihq8oi6cEgqPZm6WX0g1suSQtIf2E0bPU2DruIimRv6Zg19Q7U/kyKt4QHU9S+w0E9
	 xIEZNAYHg7vPpp0FYwZVKHg9wPUjSR3k+iXhrS0FWW6LxfZZKc6KHC0H1zcYhT9b91g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114310;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q7XGTzCe/sAanafXl4slcBOG0Z+FLD6q2DmOA7tkT5g=;
	b=LhQzNt645aQUKX0q6Dc7lXTwTDrUaBrrFLZVh/BTyDo61FcB3eCmzbfWsn5hyq2xNb5D
	 0THgoVi6UzFabG6WIKmROytQE5cDSayjXxZDtZFH+9s3dm0ATy4bTXifXl45MRbt1yq19
	 MuX55QVj38S5AwSGi0QvX8OmigeCwW/RwwJK3WbSpFhJUBvWGzE0nDqTOQxgKAuBbhv9e
	 77/9RmXvK3eIA51vi8Ro5zeL/8gkdaSvasg+XLwyc+WhumumcJXX08PNe6hlJsKN9aOB4
	 APXSFRiaKAYDg1lM1RYx8u/NNBkoOTnsWwQPtOF8zxRRiZVNEvkFQAkdUyt8KTNcemw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FNuX0j53;
	arc=none smtp.remote-ip=95.215.58.12
Received: from mta1.migadu.com (out-12.mta1.migadu.com [95.215.58.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCA8606A320
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 08:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCA8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FNuX0j53
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xwHGSLYDVHKtFW+IMge2kywMSK6cvpwA44Hy/FFB1q0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796114307; v=1; x=1796719107;
 b=FNuX0j53Gf67cat5wzAGLkVpS07WbzuV+KxmbCAKWdxJlxpEX/njKBwk3rERUXH01LBqIVi2
 imOwt4h+natAPjAv0B0wRz+LG67fQ+wBZpkgGVZQt7xWUvOVFLpuwp5VI+lFcspGH8aHySIDkfL
 qlz8z20L2T9t2eo6adK+cAQQ=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id ec4722a64613a210;
	Tue, 01 Dec 2026 08:38:27 +0000
X-Mizu-Trace-ID: ec4722a64613a210
X-Migadu-Flow: FLOW_OUT
Date: Tue, 1 Dec 2026 16:38:12 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: netdev-bot+sinfo@kernel.org
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Tonghao Zhang <tonghao@bamaicloud.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Shuah Khan <shuah@kernel.org>,
	"jiangjiehua (A)" <jiangjiehua1@huawei.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2 0/3] bonding: ignore updelay when no active links
 for broadcast mode
Message-ID: <aw6HdPDBQjGODHAA@fedora>
References: <20261201-bond_broadcast_updelay-v2-0-969e1844f2c4@kylinos.cn>
 <179610688311.3305.7238715495391461982@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179610688311.3305.7238715495391461982@kernel.org>

On Tue, Dec 01, 2026 at 06:34:43AM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> -- 
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

The issue is found when I review JiangJiehua's patch. I will add this
info (and Jiehua's test by) in cover-letter if there is a new version.

Thanks
Hangbin
