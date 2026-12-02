Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212673;
	b=xtzNkcHel3FdXF0+UjGSkquI+LK6RW9zL5L4djga45VpqXVy311p6uWONsBS64WzfNhz
	 2kM27FP9yVrcgCz+JJ6X1i20lR/u9gD92JmFBJ3nu7XOS3OxoT3JGIcr0BrEtSMruCZRL
	 OK5Eyto0nd6lngac7VbyoWo/RAKD92PD/CRVQRBeQgsphLYN5xJ9Pjs6ErKftMMiAjijH
	 WGdYTRQJOxRJ0Rsd+lciPQ30compPlTmU6TpGTKaxy+h1yV8IbFt1vDHpJF6j8rmbdicK
	 RvucRtegwCnDx8W1G9Ik7gpVuzz+TQE1NtMTI1Yb4PvtYEf55Xg+ZKLWu4yipN0ApWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/6piv6mywrUQ13x1dEpRZyAs5gQLB1OZ7R/glDh7Zzs=;
	b=XpJbt5DAQxLZO8hNFm4k0TMNLjuWxw/Yjlo5wQPGURj7EaHBAOf/iGI3ZSdAo8H4en9j
	 WKDKAl7RU3ZlsiarMCaoTyMymE3klTi3oy2ehtetAuPbMr1zVB7SLP8hxA2FwehI5sr62
	 szgmfDXq30dYJgCSfjjRsAJAonCQHlLhDIihTY6OC3J/RpMaSCL3gusUQRRj0aYKaje6F
	 aaAxWsw9Ghy0y4rhHgoLXRzWiJyEi9iqgPe9/rl3jVEB2J2/Qs5V2J+X07N4/2845sR4X
	 M0YwakIdWqvXyZud0qFwGgJxzWzertXDgga8PjLWCKeqdheH/N9uM9EL35lKL4uX/cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIcIJwEd;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E02606A325
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 11:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E02606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIcIJwEd
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so97231eec.0
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 03:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212672; x=1796817472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6piv6mywrUQ13x1dEpRZyAs5gQLB1OZ7R/glDh7Zzs=;
        b=uIcIJwEdZEFGkLUpTOazpE5yjAXIhX899kmGmo1jYjld+BVA6CxT/1GTKeti2W0o3R
         h+z1gBBXUlvRqT/H7IcaLLgw56avXGNOLzKhlrKeI+nL+kagD2J5pRbF7Zy8GAb/wpkW
         hFMnXlccu+aI79nC46TEMSVogpXPFaaNrg7Hq6u3gtw91hsP2bPWHIq/vLciggJvaZWI
         w92XqDu2XquiCsk47/IlBXfacOL8DvdhUoXZCn6Pj3SLob84bJ36dIGNU8/KSB4SIjTp
         elrm2xSAdPLHIU/mHBFjN6XqTAk6nIkWBs2Gaw1Z5LTkK88pul8Q2210FiRuk//1DyEg
         khNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212672; x=1796817472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/6piv6mywrUQ13x1dEpRZyAs5gQLB1OZ7R/glDh7Zzs=;
        b=dM+ZeKHDDAkp5ELvvoKU5kWZpX0NBLr3FtmT26Spj6f7qYFUP0tcV/010MY61VWz6n
         be0upzCIfpVJ09ZE5nTPnGL2a4OS/vadgSHxZxHCiL3Jg6mJT7j1C4ahMfIhmo+fT6o3
         6LvdrWqnVF8ztH1PCRUVjnS5dYtxLvP7uDoUFFBHtBOwmmd6AbnhbgFQ5sJgnMjXoUsN
         W/COi5ieReGqs2Ffj/7qTdZu4mWYgC8EHuFSLoK8e7YBj5vZP49yrJth8S6FoVV1gl7Z
         QkT6RKCJgJwdvlHpERp7+gV7tEzj/ZwyYy/BmKn5+oqkZgeow8q81TcbIPCd+yUTl9PW
         zExg==
X-Forwarded-Encrypted: i=1; AL+hErGFn+FahPqBBpsszvneiMh+Ub4/1wHGBnr1ibxyHfSjLdIR9YVGqZtnzsFkAVj430Hhk/oiJTSfR27t4K/FIxc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bbJj7WHfZrzia9jfGk+VboxD4Dy9bw9nBhmPS2BpQglBX3YXe
	V3iD7XPjXcdCGpwF12+J50v4A5KKosDEuojo5f/GPhdnOxyLtURD2PM=
X-Gm-Gg: AZFdTZecUf8JdaxeRAAA8K6icuGJG7PAfco9YQAezaNOyKaPpcJ3nOMLo/3RwlrZRjS
	mfvXybLgc6IcfbKuFIEa2L11Fmh39MKoKP9MCOb+CvHbDayf6CISYTMY917fVcuzNxD2/XUSChH
	KdmRdesSw2gpYCdiX5CMWsmhNQJmYZFUUzd1OxoIHKPQEzY/1LFuDkGarWzeQYzwz9G3IPQFPCI
	l+dOqguD+Vn33zYDAu6f4ehExxiyxjz/7Tlvc3rnPJyp2usL/NezB23kkphReKB+pVCeShOlUZi
	BZEsdlRAntQZXLJoJt05TW3MgLdZWerPVwiLqCzsC2pwLye+JvLwUM0d2aVF7DfhqkfDCq8txz/
	B54RAKOCtxHqOMYiaNfTn5ah5aQ1NDpUe/lShUi2DZtq2lIG1Dl5iEAJtCJUeElEUZ0oF7gwh7M
	/tf2fBfTYR7Dj1BGAZsr1wG6m6y0EekJDcTYF5dVkcxYs8ymbILW19+QTrRuCYuXuJcRboCwCvf
	U8h21WWdddsnx3Xt3xm2DHWmoDrgmafo5EM8zWM75BMB/7ZcPJB05LAhM/FXplG9ihLlqo+jODR
	RQZg3bklL6mgrnDyoTNjjI9gx7A5yvgD881P2FW1X+z7
X-Received: by 2002:a05:7300:c696:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-386c4bd8670mr25375087eec.13.1796212671892;
        Wed, 02 Dec 2026 03:57:51 -0800 (PST)
Received: from localhost ([2a09:bac5:3fb2:1a46::29e:b2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm105317822eec.8.2026.12.02.03.57.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:57:51 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2] selftests: net: add tests for the QRTR socket family
Date: Wed,  2 Dec 2026 17:26:28 +0530
Message-ID: <20261202115642.255726-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw_iRO0E7odGeg2I@fedora>
References: <20261201104515.45339-1-muralikrishna2444b@gmail.com> <aw_iRO0E7odGeg2I@fedora>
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

On Wed, Dec 02, 2026 at 05:17:56PM +0800, Hangbin Liu wrote:
> The commit description is too long, maybe shorter it?

Sure, I have shortened it in v3.

> We build qrtr-tun as a module. If the user hasn't loaded it, the test skips with:
>
> 	no /dev/qrtr-tun: modprobe qrtr-tun, or CONFIG_QRTR_TUN=n
>
> Should we try loading it inside the test script?

Yes, thanks for catching this. With the module present but not
loaded, qrtr_endpoint skips all 13 tests and still prints
"PASSED: 13 / 13", which hides the problem.

v3 adds a qrtr.sh that loads qrtr and qrtr-tun and then runs both
programs. Run as root on the same machine, everything runs:

  # Totals: pass:12 fail:0 xfail:0 xpass:0 skip:0 error:0
  # Totals: pass:13 fail:0 xfail:0 xpass:0 skip:0 error:0

I will send v3 shortly.

Thanks,
Murali
