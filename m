Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564432;
	b=0wiBpxovXnhdX/v4P2ZG3u9T4yxbOFhcHiCRJidAhX/TBA+A6DtmAGuqWUc4FiU4eTJL
	 WhPKFDuZQBzy04onlQd0phIgxyOrX+rImpmf/UDriYFQZDRPMuobV0XVZjXe6AfsqzULe
	 XN78kU5ciiUISS9MgAROtCMqF/hKiL8jnxYpMHxkZkCv5Y4AToLDBZ/GbllRusp9Sox2b
	 /DYDHkaEJJK+6VcLb9A/gEqKc/4ZXw1QxSaJ3RlXVQ59TpZBiWL/Bnsy5stz2AhY+t9Ve
	 5S0YHq+fXBQdbf17FK1lnJTIXhsYDYDQsuhre+EI/+wc+QgSb237EE46Z5fT7xkwpWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b6FPhGXd+4ne8LPh0UKZhI8BuORBJAnTWd2fY7Vvscw=;
	b=fWviEVdjFGG+0GZgQGvib6AbL8TJ5dLDHvoMMzywalzO8/Ey6cxdSlnxr+UW7Pe5G6PG
	 m5GVn8A776irpsJUxVl5juhLUcKlJKIixNm07n1PBCwDs3xQ/SZm4de32qMQAWtmYcDyc
	 6ju6ohRcMTDtR3XaALh2/43QoGO5UH1novhYUbVzlfcj0Gy9hCLbtdIxRTvtJpC6EGBFY
	 UkBOKHoxat64pgNeFRjna9lsgBbSzYQ3rkimcc6pYj8S8+41+MXgI0YeapJaQE8V9dA9+
	 seMtqD+2CefLycdiTt6yJUi8dKQXpXTo161zmi3W6HvTlBG+vFQN76KqU3IXWnRwqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/Q5STLH";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6608606A31D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 03:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6608606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/Q5STLH
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2462091eec.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 19:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564431; x=1798169231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6FPhGXd+4ne8LPh0UKZhI8BuORBJAnTWd2fY7Vvscw=;
        b=f/Q5STLHwqSv2oP//biGxjOuJNl1K6CRroMDnKt/DwzxGHLDNPCy0LTDhxsLnoNNbq
         ynP5bw7otSfNPItc/Mf7flJ51qmO1oCsoBNc6VjcBwDmqD9WbA4VIK6sN8r9W4PACXQv
         2a6Le9a8n8bGwIKinMiSwk7Zxk2l/d9dQruaaQthAXG7Vs1FK098FTrkw10oJ8XmtJoT
         p5FGWFREw8KEt2SvBien23PYFtl+L0OCtsFcdnjHqMTRFPPqYneqarupn90Kf5CuU9zF
         8BnJB2sDpYhD9uvmvOsqJ1H5aYrpBVQQoPSINtLgF9astX2bAD1lThPuDfEcEqC9UBh1
         MYMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564431; x=1798169231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b6FPhGXd+4ne8LPh0UKZhI8BuORBJAnTWd2fY7Vvscw=;
        b=aL11F9i+HNqZ6lpIQkwA54kZnSv9Me43kq0plWutxB3PlylazOvWgByUTUbicNlOW5
         pO9oWxZWT6ueyBia01EvJ8MHLaQqcXAQAfq0uQQeeXU2UUr4pTLVkoNUriUqhw/kWAw2
         iojDfGJ8B/K/8WtMVgxLcCG2qSSqa31280C0f5RYkMu2ajFtu6X8M7pBzODorMnpwz9H
         BdkCpLZ8Ig2EqdYAeSbLYIigIzjRZP8JpbOU1+5dd4hU3T3knYgRfqWjME6eUXKsWLnR
         Hgip5VCjpDSVAiIvc2bcr3YawYtwAaJfO+22aeSVXJGmzW/WOxdQ1VTpoWQwZRDBiK/G
         fSbw==
X-Forwarded-Encrypted: i=1; AL+hErERxH8z9awiWVKYApJFEsmnVNAL1R8rVhE5Kkl5vbEm5hLoS9p0K4yCFSjuCl12kyUSe6f+VT+L7Zj20u2cCPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuKUOypD2Vnsw7/clzMEwYK/o86D/27lthZ0RuSVwCI2AEKPWn
	doOI4CEcHwo2qxeDXrDOOhNRce2ZdERM2ZldcM8n8PYbrP5qh4bXUTcv
X-Gm-Gg: AZFdTZelha9hw3gTBVmFY8UByKDZu5cD0S0ufIaD3Loss2oaZ0L0xWPk9+cXpI2FL/N
	nacX5iOsm5KXL1mGVPhemKQLia2ToRH/K3DOnByMFmbksPUmkqgJcTiO3Ct+Zp+0qFP3x7NpfHN
	dHMrG/uMM9Yi0sGtSE/+nwUifvZOGzrC48O9WvCwLavq8pOpXbJyyXCaRWVT/U/BYFF4/Rue3xj
	x4gY9VlMuXMrOtvmhHKvfLzLWgQx89TE+ERoGhNHgWe5gObNyAecY2UfjskUyWbx0q7sXbHn33t
	HuFNjKDK0bAGQ08egsX4TVzDlBURfEmbMnuT2hV855BII6DAvQlXM3BnscfxZm53Ph/Nww3Dw33
	+5U15r5LWh7k/yVsHd2lIoGonnFZuK0gtDiN+6B485btNOjOS2O7E7H2zBB/w/Q1cNPQ8AC7gUg
	m8eOkg2ObmdEuSlqhjG15VuAKlSI6mWad8ggILnzoSJNYcsyBXiwPdyZSVEyDeP0YKEIQ/ki3ZZ
	KzKXuL5Asn7/Qyn0cxgQaFCAvfxB/lxaP5AaXTcRkpF9y3xlQbB3+WVfr2UmpL1OnWeHhIgF0QB
	Jvqy2PM/a8k918o3xpH/WwjZlibItmLPAEoPWExILzjc8eT/YxszD2tZrVpRvNAComtEA2AaOph
	4bN47BknvjNeKe8S/aFp1yff4dq9eFecAFeoyc/C/Kg==
X-Received: by 2002:a05:7301:e22:b0:386:b070:6f1c with SMTP id 5a478bee46e88-38a72670a66mr5311509eec.21.1797564430810;
        Thu, 17 Dec 2026 19:27:10 -0800 (PST)
Received: from cmgs-mbp14.turtle-clownfish.ts.net ([116.88.205.165])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm23536505eec.14.2026.12.17.19.27.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 19:27:10 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v7 RESEND 2/2] selftests: net: add a test for vxlan snooping moving a MAC
Date: Fri, 18 Dec 2026 11:27:02 +0800
Message-ID: <20261218032702.21626-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179746740266.3147.2475547361357345179@kernel.org>
References: <20261213152746.1354-3-ilskdw@gmail.com> <179746740266.3147.2475547361357345179@kernel.org>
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

> [Severity: Medium]
> Can CPU end up empty or set to text that is not a CPU id here?

Yes. v8 reads Cpus_allowed_list from /proc/self/status and skips the
cached-route case unless the first entry is a number.
