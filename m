Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998718;
	b=wHyYaXpX1fCVATZGxc/GdvsgbsKN8EGE7mr2h1/7+BJ+mz7fqedrFRyDG7NTrzdOA0Y5
	 wiLncDi22HHVFgdpopRf7x8qOVE1NKNwV1umY7MwRuWNxEDFC3r4u8cymv3bqqutzVC9W
	 smPcCsK9RX8KaXaz/XuVImbg3itw8h9Pcyu8UjjPQvtj5F1lCjYCJtWIsCKt3Z7VEvBL/
	 DwNqDIDM7kkoHYnfZcKTsaw3S3HgF2TxiNDsrYkT9O/bAhTGpTPO76aaHUFq7n7kP8Y+i
	 BEtZZPMdeYcGq173go45ZtJC82kIUPOIAKQJ4Kx3lv3Xv4sS4CjVstwIWT3c4yvmFeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OJuJbNthxCZcqt+VAVKgZZkcmnlzfvYBnn4A7N26MnU=;
	b=dild5JArJUSIVxr0FtBTln7OOZ3TlVY0iRem1wWh/a7mCgxg+xJH/XRjw1cuhD/ChTYg
	 64yRwUrmBELB5LkE26QpQHyGNrLfAxn/iNAzpBejuWf+wVoT0/WvVwIfCP/wdZBa2WPpk
	 U3sLf1J/qiREPbFfAPZHrBHadnC547MWfjEobQdll8v9qL7f8RDu53DYiQS0BVq6cAH6S
	 qGBnKNqbv++m7J+SwfZxarKdxjtKatDyptuyfmIMIwjpZLZDnti3e+npB//xloqD+DOrB
	 dYsAHAiPz+BbNrJKiSkWb+CYgHTiXUqDuyBwsfpPL8wIpdABXecjsaJ9rs5Vph35wFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qX/Q55c6";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B1A606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 04:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qX/Q55c6
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa699ce1cso2605640eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 20:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998717; x=1798603517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJuJbNthxCZcqt+VAVKgZZkcmnlzfvYBnn4A7N26MnU=;
        b=qX/Q55c65TsZQaVI5npxBnOQv934L9jWJbXWaVNkBoFKNxFEBME5JXDbqCMghXWhhH
         YOQXT9gFQLqui/5mrdtIa0uY96io0YPuztlQJZiPTmK7anB+/Apz93trUhPMFYgzxRpa
         3zdDO20UmDlD7Q2OMFba7zjEkZ6+/T/DBnqSpQNAzHISYcthVI+qR01VMyo4xtEwLiIL
         eo5oB/+gM9B1z4KONYroSAX4t///MGJvu2r8wvFujws3wopc1Ej4g/sDC1PqnidvtSw1
         kt3X28nK0mdK+2uxpIqlNBU5VaRTElg0pm8HjeXMQUaR6+D9+cIFpCzuRU1g4Rb7ou+q
         Yi+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998717; x=1798603517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJuJbNthxCZcqt+VAVKgZZkcmnlzfvYBnn4A7N26MnU=;
        b=2iTd/tTcInR/mNmy6maUuv+uGWUKlbPdEVlb/LMRL59Cyf2n+uh6e6zlj4oyVGFDzD
         8rCzc9+M/K25t2qujfo7OvLznAmJhRs7XZUiwQpHUpils2ulq4B0TyshWZ0AUCsUtJ8r
         XPOB/HGh1BK47lRHaRAXyCEFBv6PZuKd7W8/moOsPuGvh/TMpOrghvPmnWWRZ9+I/OZU
         SVFpoZPSxXHBpfFkTj62d0oKxTXbJpQ5Hl6rqiwnX6ymX91vaq7WcpEasjqK/C+5hPiL
         FvNM0Ks11VMESB4VeCtWCC7/KVocVwnoz4yzsje00UZyzkmzRf3DiT3cIpbLRIabEcE2
         DqJQ==
X-Forwarded-Encrypted: i=1; AL+hErHRgnTKYS1yuxjh8Pmg72CnLTgMy3qvhXc8bdq76Yq0PmpDBtAxvvPADqZdarcW0y+BvyDoG7E/GfmX0Nkjhig=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWJ1YVSzm5F7rQsWRcr0DiAfA2fSBBU1ANxlYSeBpmLSTpOiRo
	aEQku/WJIQYeOC2Kl38v289tEifGFwDe6g2oPgICoEeKSzICVAxfYLeU
X-Gm-Gg: AZFdTZejMNXn0OHaOUrBA6AG9FBVEPnoUC2fWwh+2j23OqRNMqU6DwE9CbrPxxRwhhh
	a/2hxWXnl4mtAusLygKyESTTwznWh0ge7B1JIRL5w7eC2vM5unS3fY+sfYd9tUIF/3vF/n1BLQ0
	uxBISWzBnY2XZbXiWxNJGzqxaMVk3a0zrj6WoQWf3cg3qGPtTrBdujDCADgUUg3yALicHvARdOl
	T1XYNGyicEkj7kgTvnZDhCi/zIxag8NTF1CLPWxbwDt0yowTgzm0cjJaMR2qaapbJwKGX869XBP
	bn4mek4qVRAZ7CGEiqFdZS0ZXBUN0YteDrTsLauwZQWy+K46HsBfl3fgO78vvI2pv5WmpNPvXoQ
	rzZA6BVN5/b0EDj4G+ygUmhzrJ30SkYcEzUM0xZJfKnSuarOZoA+NNHcFb9FPcpW9QEsQUD8OCS
	lypB8GosZv4mf7gBQ4qUta91dOkJ2vcvUaTFlDV3iqF3ML1T5kWkC/3AezaJ5EZB13+hCDWnb1h
	83N244mh2RJ/BtNxsyNqIPap6YApxR+6BP8NEGValBSHkd8K/hZqNOt3RjWA9roOwONIMSdXru/
	fufT3kDtP2GJGbDeiHmLxxevIwV6eVlg+emxc7Ffi9yrPfg5a3pNII5h3dwfUQZjL3BqaipJj5T
	NSW8cVr7NOMPJ/8jhee/uSieycR3yIM6XzA==
X-Received: by 2002:a05:7022:b053:10b0:1b7:8073:c15e with SMTP id a92af1059eb24-1c9b6d54b05mr4309579c88.17.1797998716981;
        Tue, 22 Dec 2026 20:05:16 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([117.20.155.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm36826228c88.13.2026.12.22.20.05.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:05:16 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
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
	linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v8 1/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Wed, 23 Dec 2026 12:05:01 +0800
Message-ID: <20261223040501.28275-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179799675387.179043.13856401828662504212@kernel.org>
References: <20261218032832.26394-2-ilskdw@gmail.com> <179799675387.179043.13856401828662504212@kernel.org>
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

> [Severity: Low]
> Could the changelog mention that static via entries were dropping all RX
> traffic from their remote, and that this patch fixes it? The selftest
> described in the changelog also doesn't seem to cover this case.

Yes. The v9 changelog says so, and the selftest has a case for it.

> [Severity: Medium]
> Can a TX path running at the same time still cache a route for the old
> remote after this reset?

Yes, and the mixed remote_ifindex and remote_ip read is part of the same
window. It is the one answered for the earlier versions:

https://lore.kernel.org/netdev/20261127184010.74433-1-ilskdw@gmail.com/

vxlan_fdb_replace() has it too. Closing it needs a different
invalidation scheme, which I would rather propose separately for
net-next.

> [Severity: Medium]
> Can a switchdev veto here leave the hardware entry stranded?

Yes. When vxlan_fdb_notify() fails, v9 puts remote_ip, remote_ifindex
and offloaded back and logs no migration. It restores these fields one
by one and resets the dst cache again, because "*rd = oldrd" would also
bring back the old reset_ts, and a route cached for the rejected remote
could then stay valid.

pw-bot: cr
