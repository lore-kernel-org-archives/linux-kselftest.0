Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505824;
	b=2+fn94EHHSkVu3eCKRw3s9/AYdjZvKlFUSnqVVsCTxo9XMKJMSjDqxRoqP9x1xWmVemZ
	 GRG5xtTshssfrHOZtffXV+4f/PLc+h8bUKc0Vwil9Zf0fmXm3p5s25H15EZ3FH1Bvn0vE
	 YKR1N+VigZmKWumQgAU9XF+YrqlHVCec57I3kPAVUmVmaL5LLM4AzwL8XARO5LKb8FgGk
	 fJt63QB/FFT9HyNeKfA1y+5ydM2oP/8POqz5u73FNCZyK0EPMcn//+WiS5qiYEU/EfZNL
	 v7PgylBOnsiGETWenDsGPhG0oJhSXQUBFineqr+WFCmrlMbjtJfx2Dgm5OzhoTuGYpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+aGH2zFVnKJUTudZjnPyToY+SCkkfmKI2x0HwrmS9/U=;
	b=DrfNFc4j0gu1PKTUelO+wU8SwgCpTsJczOs7hzf5fOi8nSCPDadJXbmwjgm6JKkmthvl
	 wU/U/PC4zP+vS6VElOUncWyLiKENN/QeF4ubztr46N4mu4riXHeCxi7dKkYDAxkql2QG3
	 JDmQQ2sJ+79xclF+o/HfIIRkWLki01bN+tid08a+K3Pvvf72f67vJ1TdGqABdW997i9zv
	 KDiTzCIl1hAANmGb0o+JZERzS+DRyZtQCnEiv+kGNjNMol7HUVxQYU+tFdKQhpk6EvYez
	 aeKpO6qzza34oEvIR8NJuQ0qyz00G18UW5aPeZ3omVQ4o8pB6Cgmqy02iq8Wmfao0HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pICtYU9P;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0513D606A32F
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 21:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0513D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pICtYU9P
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so120808866b.1
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 13:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796505822; x=1797110622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+aGH2zFVnKJUTudZjnPyToY+SCkkfmKI2x0HwrmS9/U=;
        b=pICtYU9PCw55Ks2uM/AXKRA1nwnL67jBQaOuj2Fx9UO/vFgBlrkaXOqJ1QDbsymd7D
         Q4ttNsaOxHcOR5E6yYaLjoA43W1FNd0deB73EmgPPcwB4TifJOfiWorK+6R511dV3EzZ
         QrQPnAYmwqYrxmPMXYdiFVZF53ldfW2fra/+vz4HMKhI8CcfoA2uouU04fZFzAJvRO2F
         va270hh8vvHZeHINaIJ2UQeUsm+lBwmrrTgRV5p4nQbYX7/ST4vfyaXUgeOK2YODNLMJ
         gLOdht3M2uSQZr2zXbXsyszBVnbnurSakkgCtFTJoEOJ0rpChADBGJAoFvhJZgHeyFju
         2MWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505822; x=1797110622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+aGH2zFVnKJUTudZjnPyToY+SCkkfmKI2x0HwrmS9/U=;
        b=RViq+KR3PErJz6jirUa0tVQrO0PZyBYfz4v1a5w6t+uVYE2mSLVp/WP4GyYfA+mLr/
         64pVNzXXwennwHKVBrXVVqsxMBNE31oRX8UckGQyVsif3qp6PdYOekN/0Irx9YcLvnkV
         tM7mlXoUeMFQWgDNeBb4qPQhJfBKVgkMXgld/JWgD7e4OPTtUWFj6dPhPUZcFD6d+BMj
         wULaxLJ4JIXk2US2qQA9C9NVhLnZOB3CCxbyWoiU6aSxT3WNBWGeYOfAAGWNLS8HuUJV
         nOElsTKjAN2cghOHV83VG0mQmdu8Gy3nVmPllrmZxzX64K35iHiN6+coAIhmLBp3Gz40
         hqTg==
X-Forwarded-Encrypted: i=1; AL+hErHj4egF3alhTx9hu5YAmIrSUhMK2oueqcfQjx/xSacfxDL4KSOw6KYuYJE+JNLTv2ARtEWp7dyh+84Wo0XhovI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/e6KybexIPSjZc2HTtZrEtINgPoQS050Z04TJmnkAmSKt+z8+5
	W7vzIKFHwdiLITDFL3smCqZAt2FyrZgsQ0Yq1G8MQwTelclN8mLgbG1y61npPu1gBQ==
X-Gm-Gg: AZFdTZe0vT/oZ0bMBDM+kjg/UfUO3PPh5bksRSxO9pUCCEdVnwQaDVPWOCSITLE45wd
	zb8n50yQQTunpJH3Rq4FiAgUwm+wlPE/89x7FdAO9eg1nTjBux1qRWRubTHmKbf6JTRQmhEhbGh
	D/cotLPwjmTHLLoENzXgY9WXSGBfeAZc6RKQSzmN13l4ttu9/PJUwem9IYgbCy4F/Xp1cnVrT2U
	YBwtkE9w9OgS834dyv7jf7e/A6EEj9yEFouvSYlqHmC5nX9Ee190B2ygX+LkI0EnmeFgMjhfeC9
	gdaz5Z8nak4IIpOTDWtotOFphz0aCRdiFE9/c44UeSpZcOYIme0ckBkLGKZu7LAMzEr5ZZQVnSP
	8KZ3nQuoGpctsq3aVVytBrmx34wg5xGY9O2Ho65pXVlyl1x/6GTNMUcGN11njjDBXSdLbyEF6TV
	pIQNmhsEIWS2pVJrtnhnCYAJ3VTLq2lDiwvMXLoUMimO8RCu0tcm2W0kHa2jVkJ4f13HrRbrqsu
	RQz6herj0OIlBYkPE0E5y2j5HMdIEy/q7qbrweIxQiVF0lzhUIrcLbBgyteGwRL/mTkhSvURJqY
	jVICZ2A8gAxis4dUPVCDV72nbykphf0cLczU0LX2w2blXR6vEelNl7/yDP4znwARvKPpb0y5tnf
	z7l7qosSJvX98Ace1stV5wqBUCaCWNLF/d2fTs+umUOEjjlao9BcEM5ntkEOK5yWGSNvH/a6dg4
	WBeyOCgVNE6agaG06sR2kByMA7sF4MBMe9MMnScDjodnrK58d0qeJh1Nl2ZrkuR42t25VRI9aLR
	2tdj0XOTrAblFERPhhCEMNGDBSqE7ITt1ys/wMXnB9z3efdVxqem8fgUDdZQXszw0+idEvTn41H
	1PDi5xanr84A
X-Received: by 2002:a17:907:60c9:b0:c4d:906:e979 with SMTP id a640c23a62f3a-c5261b3a0c1mr396077366b.3.1796505822423;
        Sat, 05 Dec 2026 13:23:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.106])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm286057766b.3.2026.12.05.13.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:23:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	nbd@nbd.name,
	razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	shuah@kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH nf 0/2] netfilter: flowtable: untagged pvid of a bridge port
Date: Sat,  5 Dec 2026 22:23:40 +0100
Message-ID: <20261205212340.26336-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205211954.22155-1-julius@bairaktaris.de>
References: <20261205211954.22155-1-julius@bairaktaris.de>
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

On Sat, Dec 05, 2026 at 10:19:52PM +0100, Julius Bairaktaris wrote:
> OpenWrt reported it on a realtek switch (Link in 1/2).

Pablo, Florian,

A note on timing: I know nf-roam and nf-ifb are still under review. I
sent this one now because OpenWrt users hit the bug today. On the
reporter's switch the routed throughput rises 1.5 to 3.5 times once the
flowtable matches:

https://github.com/openwrt/openwrt/issues/27001

If you prefer to take one series at a time, I am fine with this one
going first.
