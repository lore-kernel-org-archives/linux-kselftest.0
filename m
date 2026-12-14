Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283318;
	b=LMutALejOcCteLWhJBGy6UlXdlUOm9bjRjRtJuIUg5WvWQJNuPF2G+w6O3R7J9x5nRcl
	 Ec8XvaSodcogscW1L0GDzYQC3qUu+sOGzUIaD4NacF2WzhbmmX4t8c7YCLox9xjuBa4mn
	 Z/qC6bc6P3JWCoyMYf8I4GP0pBD6j5O5GOqpfW3acGr+p4mTvb//olsiNrKZ55vstma+h
	 JN7e/7TNfav+sMs1DC0nDPJ4a4/HLGrGKle/4qGZJPTASDdyt+A5Ad6oJB/F/UNqSfkGn
	 qJZMH5ocDdUxZbRUwBrWAxWAzxP/7/V9cETk0JC9nQGXxqxHrpo2RtKa+xocB3CFxfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JFcX1JtAFcRR5WYAqR096dOcdgjB+K7hrsqb0oy+V6c=;
	b=kTwcwn81joRBnJ4/8gDirJmv5eBjHQV3ede7uk1UJOom9Ek84aHDmrhZQSV0+Rb4km94
	 J9wfFvIMyMlOq9VmogXovESERMx/NYfvNgRkxeQmahVcyQ9Km5OXVs80j7DI4fdNLrQWJ
	 j3y8uMgmt9+kcBfe5sKKnqqryvsa/Tftk1M9rumT0SY1W6hI/EWu4k5NLrRxcnVCf6R9E
	 dRMZaEKCeq2ryO5EgSE8e6hmeBlaYmeUBPN2EvneAXYYO5YlJtDtBwBGUPH1yUc1o2vUF
	 DIXJI7STa0jbTQ6xOXR53fLFsWmPwiIvdOo0fKe/mRTv3YVoeVXDw4fS1PtOVJvkkyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=yjI7eH4J;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6356C606A326
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 21:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6356C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=yjI7eH4J
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f9938cso44431c88.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 13:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797283317; x=1797888117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFcX1JtAFcRR5WYAqR096dOcdgjB+K7hrsqb0oy+V6c=;
        b=yjI7eH4JFjk+rP0naVV1tJ/kmwRYEP7hQcLIFoRoZOKjuwYcmGxUos3NEqEY64++Gy
         5fynDD1vpaOjgKJ4YDXPGFyQM778ujO9uejWgibrgYwVzdi0925T3nugGAEHLn38sYVj
         x7/g0Cy5rTiwOLG8H53OLzlFyzn1Uu5FnDkNOvkWIHasPhY3hkFRcP9E0ujyYjG0nBLM
         XQBkhI1uyDIrV/t5nEKEtKlnuwrLptKtvC8HjcvdWQ0AOS6WME/N4o/65KsT12KFTHeq
         c4LUN4dIh59HR5VSHOtoR6hI/V2wTyDiZAMC05CeMugTieZAWbU+qDYJjHkMU0rGUgN9
         HqbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283317; x=1797888117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFcX1JtAFcRR5WYAqR096dOcdgjB+K7hrsqb0oy+V6c=;
        b=XLsJc+miRPkbf9AG07+daFCY7fP9oMnk8G5l/tVDLOS4yWQDFyEFz4/2hlvBy3bVkL
         r6nzTh+EBlZRQIz3PM5MKP0WNKqEHgjVBkX1g2S0sC3FYwqCeQf+699aN4Mbz7sfI+gm
         Musfn55A/GcYQUbCcddrfig8RHqUdLKVDtzw7/FfuOy1XtjtmbrGLV80UJKYtoeNiZ8i
         MuKECZVLkd2HDTIMP9T63PILqSVPHjEIGxkmichQiB52aCe8doyQJvCWDLtyIXx/Wh0w
         at9V2dR51knPlKIXyX/qNVtRX1l9Xy/NuvjrHV1XnLHlMwem5lPP15OYxQiMHgtCuTwa
         BUGg==
X-Forwarded-Encrypted: i=1; AL+hErENU+NsjF49gHOmg5lEWxS/fm+5e1voRVKgQFiXmDrkJVaC2H+wW/8TXyoaB7EcU2kqDgqs0PGmKK37/kLJUoQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuThtYY8caWsfRakeSwU6u1V8B3dS+M0EJFdgGCHWuJ+i/6vC4
	TvXvhbgnCCRJiQhXeawfX1mhnaBsFXGI/gafxdI3l9LLbFVymDAyzZPG/RxUrXPuMa8=
X-Gm-Gg: AZFdTZfG38Ef7tqCSdDFK+HGAutA998LdjmHIUfedVViypZTDr2Afqxe+VKa1LETAL4
	rNrKh/PQYEWm85pHsJ9hI1LXCGgCDNWWL460JTZfSHcLGgM2WTTAphiC2/EGFX0OQXo8kOQm0bu
	jatG/pUykJSXgmJw8w7QUXyG64Rvuli+yZeJ4KQjdU/FuaHPQOGlhaohv2EJdpQJG0glGHxiyvC
	Zhz+CQBSUWXF7BFCMrKs/hKXi7dEXhAad4IE2r9YkUjzBZAk+GbWV7tjTHqEdZlLLG0K5C/N1n7
	E4OhU9hDosjlQ2nhFg7vHt1sifMvYOgkL0jqTWZhsvFM7BCMcSChJ1YUNc3E/xfoilNd3/cyJTE
	87XR796MpSAYwMyIgTtXVQPQSJImUHhJuyozpqRkbCzS8v9DdA1e6kJTp+JdGT/ZIeiXKUDKh02
	RUEao3/odSG5LcxZLliBCcnW+495oHBVEk/4hDY6p0abBysQGcx3OzM1EZlQEfrFv2qNtJVSH3n
	C9blvuTRwrU8ZGC0BZ4l73hw66+P/UvvPUpwHtn7iFp1iFqTfnEqaLEmjB0S7XUgaaV2dO8GoeN
	ByI+GWLbw9rCrJXBO+ij7cH7pDtSOaxWniWQ56P7ZCMvMiWonKomKgJBCBcRhWAA8Ywz1PR2Dm3
	nRurw977/O0yOfb75bcX38LoQMEw=
X-Received: by 2002:a05:7301:688a:b0:372:32a1:b384 with SMTP id 5a478bee46e88-389f642580bmr10661056eec.33.1797283317341;
        Mon, 14 Dec 2026 13:21:57 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm27668427eec.9.2026.12.14.13.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:21:56 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: willemb@google.com
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com
Subject: Re: [PATCH net-next v6 00/12] amt: add an IPv6 outer transport
Date: Mon, 14 Dec 2026 21:21:53 +0000
Message-ID: <20261214212154.1957608-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.24374502a8ce6@google.com>
References: <20261202043200.286260-1-omar@blockcast.net> <willemb.24374502a8ce6@google.com>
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

On Thu, 10 Dec 2026 22:20:16 -0500, Willem de Bruijn wrote:
> Please fix the shellcheck errors in the new amt_v6.sh and amt_gw_v6.sh
> selftests and address or respond to the two Sashiko Medium findings on
> Patches 5 and 7 [...] in v7.

Thanks, v7 will do all three.

shellcheck: I saw no error-severity findings, but warnings (SC2154 for
ksft_fail and ksft_skip, SC2034 for an unused loop variable and RET) and
notes (SC1091, SC2317, SC2016, SC2153). v7 fixes the loop variables and
silences the rest where the cause is the sourced lib.sh or a function
reached by trap or slowwait, with a "source=lib.sh" directive and
disables that give a reason, as other net selftests do. Both scripts are
clean at default severity on shellcheck 0.9.0 and 0.11.0 in my tree.

5/12: the DF=0 case is a real gap against RFC 7450 s5.3.3.6.2.1, and v7
will fix it in code. An IPv4 payload above the tunnel MTU with DF clear
will be fragmented to it before it is encapsulated, on each tunnel's own
copy, and every fragment is one Multicast Data message. One with DF set,
IP options or GSO stays dropped. amt_v6.sh gets a case for each DF value.

7/12: dropped on purpose. The Discovery and Request pass no netdev, so
they stay out of tx_packets and tx_bytes as for IPv4, and
udp_tunnel6_xmit_skb() returns void, so a drop after it cannot be counted
in tx_errors. v7 adds a comment at the call.

The Sashiko Lows from v6 that were correct are in v7 as well: the 3/12
and 8/12 messages, a comment on amt_udp_xmit()'s dscp, the 5/12 drop
reason sentence, and two 11/12 test nits.
