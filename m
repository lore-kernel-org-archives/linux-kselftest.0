Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651667;
	b=oa6hPi32a1fgNEML2mPo0LQJ38O4ASmoesk3d8+UcycHqbQjCMZifTmC8ThNj5hSntDK
	 z2HA2rwnZ0tD5YE8+f5+D/QWyiqJiJ0zou4wfMoWQxe2LosHTnA8ogq0DysIzCkeaBHAk
	 cK62GN2Dn4YrFrK/ehDOLN/B18VWaPY+Wl87VIKMv5ISqwdwISv8VDWk7f+RZuNHKSL+q
	 JL8hx8rn92BG50eNe3DRyAX9GoRmJo6FycSP0G9/+CppGy376jgIaZuc0SIW1lXoiUvtK
	 xn6u0aaKgywG12YwGYQQdgkRPgxRTddTQD7Z23gHCVFpYOVVJ0PUnox7f/QGVxbJdXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tp4yRq/J8uBj+xlMNl47mMeERAiprClvNyY5lCB7fTA=;
	b=vuk9pqJWwH9ixTEN7CKlE0Y25P0K7S13GfGH62jR1ZlomA2yIGlo5ZDxzw1BWE8lc1oC
	 gLcBglvbTd38O0CJmx9GJf8g3naKOJBNTtq1XUehuhmzadvJ44p058fmYDQK/1/qtEU8K
	 L0AyBM15iCBJyFiM0/rYC2R8kXIjou/GDIXjrqaoWYzjJNspypCiw48mPoO/NblmIqvSZ
	 nNP+ELArLvKGEO7HLs4xRcE4VqoznV7ZRGrWDF6bXpGnm5PGdMhhmM2eWzoe/S1QGR22j
	 z5B3RSlCrOqM2gcjsmSyFUY9CVLSx5eiebBSAoxif5a0/aUEwUY47HgSkV9Lflp+1SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8Hvx3NA;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BC0606A683
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 17:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BC0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8Hvx3NA
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso4848620b3a.2
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651666; x=1799256466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tp4yRq/J8uBj+xlMNl47mMeERAiprClvNyY5lCB7fTA=;
        b=Y8Hvx3NAgb++be91UDdahV/dovzlRcZoR2w+5MTE//AXU4q5EScDv6sh+3IKaDsq9M
         uiWJO+cEHw9NlGAZXDrLOndGLwwf3RMlH6yktpHXD0SLJ2kV9Ez+BxVYEHoDWfqJXGOa
         JuqJjzFkcUm5GmNNK23w3uYCm3M8q33m8jMgkYLf6sSy0dYecm8MaWRTZIrp62KGPXjq
         tThObFtRZyQfT+e+9t9GV8Kh0jvy2YHXZGVHoyejRfc3B/F3mFN1uC7CctfURYYD2TFZ
         ozMBjQ6wmIYYfrhjmgrjM2Wo7brKysp0qI//uxVAt324zTcO8kcPFE/8OGiPqIv9wM3j
         5ULg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651666; x=1799256466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tp4yRq/J8uBj+xlMNl47mMeERAiprClvNyY5lCB7fTA=;
        b=nipSUSzoRIit66uiAl82AxkDxwFmUe4QAhqciQm0TPdqjeyFW/XxRSod/rsebrsz1A
         nCqrbmxvnb6kXzSJcXC3ZhzlgHHJl/zJlhDTk/gYtwdRoh9m1beQY8ZaAgBZEqYeQPAu
         RzFn+WHFHNGTmsbh+EpMRLBrt1nCGzCXogRPDqZSFTQH+gUS+Y0rS9kU9lxdHZeHAO6V
         525vTt4vWslnzogGzeJdRPA2mZBK4cQzTr4p7HW9QtsH/vnwstjRoyIoL5Qo+Sj/Z/VA
         NKL6AhOEgDHMA27COsTC0+bfPZBqDPvxCzojJ23A9UuuuS98bHEY9vI4G1zr4IHqtutF
         DvSA==
X-Forwarded-Encrypted: i=1; AL+hErEnK0C82yFEcH1EDZMJQJt3saBKN3hulYmdDsY81jJfVvY+C7ppTHolWB/eavXB9/ml2WMMjwbns5h7VjYCYew=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdey2/ToglphKjH3TaLAhl91sJopQu6VlHnnFcLgLqKPIES2oR
	0jSBdgfnIxkrR33coiYy+KJszKYlwfspgM54pS7iKmEiq57aQHoNhcXg
X-Gm-Gg: AZFdTZfYCuPDnnx2jSvgShxch/T0v5dCfdO9kN2eedWNG6IEIkvUsfQq7zLRVsE4bYk
	QDTWc5KKO7V8atDf/W5ISPg0oImthin8+qlyLfOpU0LUImRzwsnT+sgQOgDDxJLec8JxdIHl74+
	5yLY0+/cFZj9ooYrhQ0MKmu5yI+Awb9ZYgKEvDUvIoxBKhU1hUDagDVT1MaUZTlTekDfvgKcpJm
	BqZ2Hr1hgMeDYWybCgYlobsTGb/UlD1764wE+dvRifMNEF2TZINj2lQyyfm5IdmOr0Qy2k++CET
	gquU9GesU5bb0DygLWEx1WBc3mSZ7keV0Vnkby+1hgu9wYqczUJy4KgIwsnBdG5WaHWLvOARvuL
	y5C3bnHkHU2uRGf7u2/PHcjvCpkFbV99MgVPA2IAtBaLEt0K1bYpPDDGb6FCbL+AY+jXzybnNqa
	0cdevegfayR9zo0B6gpYrvHKIciW2ymGcMht+p1cRp02e9H4q0f7k5JpnmIXsrXanKeaVR5ILz/
	YBK7WnMcx5yNT5xFd9rVtZda8Ww2/c1adAm0eZljc4vBuUuesA8EN503DXeZQZHWzsLS/2xVEQD
	+osFOyYxbQZwp19edJQKPWI03sT8Im3e0mcBgsPf8XkfSI9PY6RKaUI8gMtGde6yvXs068c0+Q=
	=
X-Received: by 2002:a05:6a00:2e15:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8f274e26772mr21632774b3a.51.1798651665892;
        Wed, 30 Dec 2026 09:27:45 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0f5csm23784993b3a.57.2026.12.30.09.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:27:45 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: Re: [PATCH net 1/2] sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
Date: Wed, 30 Dec 2026 17:27:38 +0000
Message-ID: <20261230172738.26542-1-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179864434605.2435140.6438205901320207074@kernel.org>
References: <20261227172253.4105668-1-w453y.me@gmail.com> <20261227172253.4105668-2-w453y.me@gmail.com> <179864434605.2435140.6438205901320207074@kernel.org>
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

On Wed, 30 Dec 2026 15:25:46 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can SEND_SHUTDOWN be set here on a socket that is still open and usable?

Right, it can on a one-to-many socket which is not listening: shutdown()
returns ENOTCONN, but sets the flag. v2 only checks it on TCP-style
sockets, and has a test for this case, which fails with v1.

> [Severity: Medium]
> What happens in SHUTDOWN_RECEIVED if the GFP_ATOMIC allocation in
> sctp_make_shutdown() fails here?

The association stays in SHUTDOWN_RECEIVED, where it went back to
ESTABLISHED before. It's not worse, so I left it as it is.

> This is a pre-existing issue

I'll look at these two separately, after this one.

The comments on the selftest are fixed in v2.

pw-bot: cr
