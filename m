Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649157;
	b=aubdR6imEocbHGY8NwDbzVA+A3PIMOvnn7GQbz4yANKw6OvWWr7TD3dOAKqbAlb9dqip
	 p8vBvv6WoOofqhCVF9mm4kKm19Iax1xyrZuQtWKhKS5t64FZj1HVa4V6VJ7MSgFQ+NveR
	 ryj4b9fL9BE9WDaRK1n6AkXWd9THD9l91hRwbJHiWMChaWUWuhtEcEo26xERzST6IjY9i
	 dpwUfzFPAivJ8Q+C3pTmtZXOnNO7b1igNQVA+hDkLHKN5o+R2PYJwql47ZvdaKMQKEIo8
	 7gupPJm3OLfV3zidufKVQVOu05AzfIhdWMbxe6nkE5FcQ5PKafFVZ9ETBOYGl9z92Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c9AMf0yAWDYuuZKt/Vj+pE2yQiCSnX5pruImmVvxCZo=;
	b=XHKWNWuk2gSsoFRu45uR8JMwRHNrFweDn1shLY8VjlEWoztEjHj4lLCCMMaf5by7i3fL
	 67r7UadcY0a1nyHwu9fgFhSu5VLGjrzgZbujGA7NCTaSUMnostVZN2Bt4O+/vv77ITbTY
	 7t4gCxNTk3llhCgM+/gMC9jlMH1ezm1yCShT5GE9DDJV311UsSsK+LrLESgcbm9w36wXb
	 L8jwJGX61ySz9/1kCpN6IBB8rBkaTTHOCCmnkJhM8568FEQyEAACEJyfx8xwobB2oO1CK
	 zsWpeZaJ5M88Zug+Ly3jN9KIjXgK/thTDxbYaDzVlawMUJgSSDmuIybtk4gNGE6ScRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=b6WjjCpB;
	arc=none smtp.remote-ip=74.125.82.99
Received: from mail-dl1-f99.google.com (mail-dl1-f99.google.com [74.125.82.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CFA606A31F
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 13:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CFA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=b6WjjCpB
Received: by mail-dl1-f99.google.com with SMTP id a92af1059eb24-1b5d5df1f13so3916487c88.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 05:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796649156; x=1797253956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9AMf0yAWDYuuZKt/Vj+pE2yQiCSnX5pruImmVvxCZo=;
        b=b6WjjCpBQR1A/aNWSg54Q7zpN7FwiEh1eEfVWhzxacOW7WqSmYk9JBDN00a2CvSmtV
         poSIs1K3Fj7JjNYhTnk9fC+bOOISGwypwTX53MjyOF0bSgzANFmBht1yo9DsB3eS6wqi
         PwoTmiAKMtka8gX6RVgZtgMeK053O3ADJC/fnGvxFhc01QWW/96iytR/cLqM2kyEJBpn
         wxeAeK4ua7a7YgLz8JUiwncWFvb8dmmNkM98lxJLRDUVhu9Qbw4Tkcz4nF/aLLt+WSGe
         OabLNzxtI4vITxnNBCjPIyQo5kfInj2cCywHccKI8Ika7wp5z7GNWR2ASXZo7PbFXLGr
         hgVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649156; x=1797253956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9AMf0yAWDYuuZKt/Vj+pE2yQiCSnX5pruImmVvxCZo=;
        b=fUNrsVV6JkX0jk57dxhDwcNkwqQc0bsgAiElsBWSthDB4fW/n4/RyYwxoKa875Fllc
         /kN0Uov4VTgChbtLTKvpjwlgJtmUaOBxgo5vS3FuUn89ywrbXpI8CxTO2RppOnIc4XmR
         SJHg7ddaoU/obxHw9N67JWa1tP+AU7bjEZL0TiVBly+GM9e29G0zwhaGzbxgWw7/xS70
         h588JZ/lQ8ewAsqN82EWMlJdJfA8j9nUKBDXkaQMnG6NRg722CwJlXR6wX/+15ll4VDO
         T18eaNAqFWQd85cmWCs/bKiTYf9mUksMyM0aaiogUMurofoQBbZsHOzlkxR/ujI4qPAO
         +0tw==
X-Forwarded-Encrypted: i=1; AL+hErEWTqfI0ik6EZfd7uY33zqYC3DtKaEalHkIoRs1ra20gdg+5Wlw8cD+cHr6zzGzq+wQM2MYBXnLjiIgRTJbThM=@vger.kernel.org
X-Gm-Message-State: APuU4Z83bLDZ4Fh6YuKt57Txp2lmphToSbwbANRma7RhUjgj3LF9w7Wi
	0mkdVmW/Q0a9bixNdCH1PzGumbcxe8nFnoedsBTE4cwp9NEl+TBgFoBnULL0QHbgjml+yd8HoFa
	CkRH1FRc51OZ8xAnuFLJ/esaZQ2fsRmMeqFs/
X-Gm-Gg: AZFdTZedqDA4OCVW7jFBRtgdcZVdeVRnXVuuUpPYOVn2r6PYUlaG0vhlnbLR8LinX++
	xTDBh1r0f6Ez8isAqGWPybsyKCB2Cv4BqNt2HvcJ46XzY8QaOotE0zWX5PsS28U0dnWIofiyvTS
	sMseQdc764VDGRLYTQ2VVBpQdOlNvvtyN6ixblalVofwEh5RU6a7YWMZ9x/eiSl08KhOU7FExSh
	KqVuJKJTAFlICe9Bxgb2p3S0VKgNzhHX0SNNKVtkOsPwcuzMlZDUy/VCZek5xJcFdikupKuKWp7
	K0srPjI8XDPXXS5Mb+KIk2+eS6G4vQHtLz9B/hQfdwQJArphj4EiMLdApVws5OSpamFXVftSISS
	hfYQmipB4x9HiAbx818mWtPfJOsFvzuiQl4qdOyY=
X-Received: by 2002:a05:7022:294:20b0:1b5:3417:9bc9 with SMTP id a92af1059eb24-1b5d7233662mr9994541c88.26.1796649155530;
        Mon, 07 Dec 2026 05:12:35 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875223453asm1753619eec.29.2026.12.07.05.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:12:35 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id D98CB3400DA;
	Mon,  7 Dec 2026 05:12:04 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: hangbin.liu@linux.dev
Cc: netdev@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] selftests: fib_nexthops: Reset rc before the no valid neighbor tests
Date: Mon,  7 Dec 2026 13:12:04 +0000
Message-ID: <20261207131204.1535284-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axZyHMpvjvy_9WuA@fedora>
References: <axZyHMpvjvy_9WuA@fedora>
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

Hi Hangbin,

> Each run_cmd will reset "rc". The later checking only make sure the
> system works good.

You're right. This patch can be dropped. Sorry for the spam.

Tim
