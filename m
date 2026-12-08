Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701237;
	b=vvmSF3h0MiHrjgdwYRm0XlopDvVbrlv1Q2rls8TNsn+hDQMUxu6YDo3yRQ2veiN61SN3
	 u0k0MXUto42xRHZDdlOew6CBGJWivHrg9Vqh3f6445hk2c4EebjSlUtCUHbzwhH2qLaHw
	 itWA7IuvANE4heTeG9xCcvBjPYgc92wnvrFSRcYNZ6Pan+xOLVRela6KkX5F9SQBSFG3T
	 W+JrUAQOKM2R+GwvdUJY65GIdoqJQncIAHjJmeRkelYe9mDcVXph9hqA5d9GMIzy74eCe
	 twF+CwOsUelthOhQGOr4l3WvagUS+hQTVhoGLYTQ8eRZv9iY9ZEwImejNNPPsL1DmtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=XbmeS0g7B5DEp5jijLrwiywxfqPr7mTwR50gbIEoI1g=;
	b=mzDjRGoQ3pG0EBhKUfLnancrWO9EPPDWNcY/AtG/8iEzkrq9K9HzR5Y91ToV9nfKOV1M
	 7mlp+ewuQGpYd3S2RagzHNGJ7QafpyEFJ/KnoY3FbfHVdvifE2b53ifwYIg6nSREqOJRN
	 qSbQ/GwwGbPBCQAXvgN6KfM+DfMO6+ZLozePPRT/wajw3W05azEZEc5xqUWHBBu2klPrF
	 71sK312lIPpqM7f8ct6LG3l1FjbmIl9U3Z1oW6VMpEXhnYhLQEM2OJI+clUUwzv2mc43N
	 8S3ucFqLrQXhl6VfNDx9MlVRil2tudu/wwnzGQeNRJqzUXq6c8TBd2xduVnONb4qqug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x366sIs2;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C54606A336
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 03:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C54606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x366sIs2
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4915920a12.3
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 19:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701236; x=1797306036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XbmeS0g7B5DEp5jijLrwiywxfqPr7mTwR50gbIEoI1g=;
        b=x366sIs2oE2y9+EQqti+I5Hm4wvuRdz3DYH+ANB9z21NRIHzgkU+ZaakcpeHuAL1XO
         x0Es5LZw8Z35WzT5ZRpeL7+mV3xeqkLjOW3KRpIfLmgA8SstAGzNk7xSK9sI4pCkHSFB
         tG//diA2eaHVsVgeNGX9wsRfgL/r7YP4QKwMXvGy3D/ZCVDDHmQ2C177T3J4TGUgabtz
         c9hpCzhH7Uj1gbe8gJ4Qv1t2xGjsse9IdxAmbAbVZhME8Xj1XEAJgBZC4FNfkGW3TxY8
         gEz3apWl/pCGjC473qOdKjK0rvY95+AJF8IKM/Em1hr66fbaPB123CCNDToZiMlZ1GHM
         fTCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701236; x=1797306036;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XbmeS0g7B5DEp5jijLrwiywxfqPr7mTwR50gbIEoI1g=;
        b=V+irlKicFNpgmKkCv21KetdxuhkUXJALkCsXopBv4vDjaRhQg3HW4xppJz0m5otUFw
         xnIfETPRJpAzEKoT2ZyZ0v9T1cjp9rsus09k26zqYFzEwIdmEBJSWxSyuE+7dR5cNVa4
         9pZ+t4wq5/gnIldOt9P9UJAGBDWOMYQpMRJXBNi+FV8UFOvz0JoNGN7sFPN7glwzT9/0
         QeiQYGzYrhXY3NJQlZ5kQA/gV9Ofzr+t4WEeHdx3kZViNGL1UBm98EwuA4/ZRo5wuepx
         0kzc/pA0E5qMw9wd5CkXuJzihyvYOH0uaMWzoVJ163NTCXW9khVYqp7VCNHzoXel+fAG
         /Osg==
X-Forwarded-Encrypted: i=1; AL+hErHxRRy1lEWRotJykh5OP2zrw9XAyOzavK5NyWdRXQfTVvt25/lHfkdqzsU8PpWSmYoDVOqEP/Q49GqN+4I85Mk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVEAMVkaiWflP1KsEg7/zjhvYk84d46c1Ehdbx0ZI0rvPoyWmW
	lDivncVovnbRgoOj7qGqWi0yQgLCHGXMyJyFsCT+Q3H+WOsYiv3crA6S
X-Gm-Gg: AZFdTZcCKoCx2m1289M3ay4kVRUMr1UpkNNzOGiZf7XHVsy5f/TUiZWy+Svpg48khA/
	JaXvtDQk8QGqjLkPqYpu9ZXMTA1czMeXQLkuIenRH7CrzCaCyQgECPtEUHj/28ifFLDyHlxwZnB
	I3uZsOLzwk+1X4/ZsGEgixeAYNg21cJ/pnZdVR0gApzybuuQ8uZzd9hQuEkP6kStYlA495cH6UZ
	1EzxAOrFdkKLttlT3Oz4XFdReEB1r01cyrhIH05Lyqk/UTOJWMJkpw1VB3h8zAs+3rGsn5pnh6M
	THUPSfail5PqAWeIHUTRvLnPGq5ALpgGEKppRLYJES2mAp9eibXqt6IZovdsPxWB2IuzqLbX4v9
	FqG9Mqo5r7a/Drl7u9iJT7LOK+jYjGncgVIBFtH1yCxJ3qioTtJ4CKPhaCiF7D4NPmlpEpGzWe7
	raiNamHfkTuEcWylGWKC0hGrMuB6HCW8EClBo5og9jCQD+N6elh3hstcO8/k8TxFHjzIUk4EN9v
	Pm0phAgJ8pJrGsIV7179Ri/rod/kLHkGGAbF30XV7Lw8ZsM0nXfDqtbv9AycwAB4HMkfFhNNGpG
	hu46xP7aifUSarxz7nd+85f5Rha6nB2WKxOJs1fq+0mzTa1G+2pWrVwOoTxY8i3+AzEQFhHn5Q=
	=
X-Received: by 2002:a05:6402:550f:b0:6bc:a8dc:5503 with SMTP id 4fb4d7f45d1cf-6bcc1d0ad71mr7254315a12.13.1796701235648;
        Mon, 07 Dec 2026 19:40:35 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bd749898e2sm45452a12.8.2026.12.07.19.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:34 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	mvohra@vmware.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 2/5] erspan: take the COS from the mirrored frame, not from the tunnel family
Date: Tue,  8 Dec 2026 06:40:07 +0300
Message-ID: <20261208034018.216108-2-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179630153945.3146.8297999303296790417@kernel.org>
References: <20261202123613.1708463-3-littlesmilingcloud@gmail.com> <179630153945.3146.8297999303296790417@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

Yes. I reproduced this on the updated net-next base d61ae230f2f0
and with the full v9 series. In a VM, tc ingress on a veth mirrored
the same QinQ frame (802.1ad over 802.1Q) to erspan and ip6erspan.
With inner VID 0x4e0, PCP 2, DEI 0 and IP DS field 0xb8, the expected
COS was 5. The base gave COS 7 on erspan and 2 on ip6erspan; v9 gave
7 and 5. Changing only inner PCP to 3 changed v9 erspan COS from 7
to 2, while ip6erspan stayed at 5. The results matched for inner
IPv4 and IPv6 and ERSPAN v1 and v2; the capture verifier checked
all 64 mirrored frames on each kernel.

The v8 commit message overstated where tc mirred leaves the network
header. On this QinQ ingress path, IPv4 erspan still derives COS from
the inner VLAN tag. The v9 2/5 message now describes that limitation;
the full series gives ip6erspan the expected COS on this path.

Thanks,
Anton
