Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798493465;
	b=13/sH1SCyJGISv0Xtakk7A3GSmEGHClvDhsY0LAL1YGrCht15kr8uMONKDfSPKDFRrCO
	 j967Xvzx2gMB7IuI0IheGL6iI4Mt3PL0YYIbraUa5NrF+IKy1Qt/DMb0VsWw4cd9wu+rq
	 0ua3alNjotCQuQa0qGvapwuOo4qoikePOwE+IgF+PBaJsPgIlHXFbdEZrfH7X+LV2Po1t
	 BZipuRgsSx5tH5pDRefkGlhhhJnwOcNfKll1H6exuTsWC8a2vMRqUfwUy2GK9YPCVkYb7
	 b1QeEkdhtRlS03pHYHMRS1eJxPL8uO6W4DLC108r4ldQ18PGqi/QHr6Wdi71apw4rgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yo/8NcST0t5Rjo7hG6p/gzSFNyzz4Zp+Tk4dXI23amA=;
	b=HUuKObRJ/xMkFXfY69wyEQSmBdm6neaPjwjxWgwN7tXEoeX74bcJoCsCHiS1qDIRFeyg
	 F+Hi0x9UMNHcDH3ZZMe5ZM3Vg3JffsBbdQwiZY52TkYUHBMYeWUw4hPJcrlEtghHnGhLx
	 G9V3vJW9JFokWGRzPIfbziU7lXGdhPImU9qLnwG2ypQRMVcAUl3fnFYxiBs2uV/1UIsxs
	 XkTexvwBgiu6xvHCVUpV1nE5K2k2sgxWlTBAuU6+Z4Ot/K1dBOTMHcjDT2R53T/1vLjjs
	 3mKLzvf/CLePI7o3ldwabpC+HHMwtbmbaKTTch4q3kZvIelmZ5BkWAJUWl2MvD5JNeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoMWeG0G;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E47606A335
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 21:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67E47606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoMWeG0G
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so10699391eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 13:31:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798493464; x=1799098264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yo/8NcST0t5Rjo7hG6p/gzSFNyzz4Zp+Tk4dXI23amA=;
        b=RoMWeG0Gfh5lNksQcfIvTQbDELJIT9MueV6TYGC8yhH38452TEwfCSpwyTAExgabYO
         ofStOqQLdnh3s7bpDqNQZ74Y1heW4k7pAdRqaEKZ4oZN4m0z/GgkkduUeBFJlYzgWTcN
         75frDRLYitdrvP9GShQyBfhTDgJr+Wdb13i65lvZILglv3mEIwLtDki7pGDSlOqYkGMY
         o89cdIFfkTkiOa0bDP8U3IX7x10cmZXCTbL2qJo8Lx2uj590qAQo2K/sCMSeedA/nF8p
         vNtvOVmutVQfh0MpxX/gUt6S/dWGHJo9EY5/Z33WaCJ5+J00xuw5hT5+nWw0bRtjAPf4
         1VfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798493464; x=1799098264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yo/8NcST0t5Rjo7hG6p/gzSFNyzz4Zp+Tk4dXI23amA=;
        b=on62uCikHf4vhzTBv+FLbJHQQXFjVk54TqZBeTV+X3ToLcp70Rtz2D6wIhR2vhTLiu
         wOoo7Qvc2J/3FHsSTauNTF99lLw9iwHsCiuvGIKoP3BayBdtaePWadCE4AgoTNiTH+F3
         VEv50idar5ECL3iOe9ZfohyBaMT/H3z7EXWDuakw0oFElPosZ7sYNFCehQ+22efVt0sC
         gMlpdoNi6Hx9+Zt7/H67MfBBGBJwpaxM76t5fy1MqpEb33hdoHe370ZOC+fHwEuu/lhH
         7xXjcGjTCAi1g1hpruc1NCZYZYGuY5sZIk3w3qY4rNiHrALJ+Al+TXv1KW50M3qJK2BM
         ZIOA==
X-Forwarded-Encrypted: i=1; AL+hErFvwUJaBGnXbiLXYoXujZY1oLq3k39jhqjqTWI/J6pfq0HMLalnUd3Z6ccXN7FBMsfn5mHtvs4XXdLGVGjw/MM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIOwpKbDbJjdxWvYUP0g/VLCg3k1UVoWdg4FFGtfKqR34pHPBQ
	x7VI0vUEXHc5M4/XURSqUXVUeYivWpnytmFTgyxCymNrd01tco+Oh7Z0
X-Gm-Gg: AZFdTZcZvTe6b1N3Q04rNo3Od2sI0tJ80YKFYMTbrMlBJSuRpYxJXAPOdiJMM2m3Iy7
	Tuwty5H0sZRkZqdNLKxwblxuqER3HJeHd9qnXP5db/bM6Ah8p1ndz8GLj7qgJu6y8WTvYJlzarv
	KNwGezLvvHRz8dkWW67FyQhMUIQejMN3iUHonwp8nnA2nx6A3yOAxY/rIFshxYMOYKb/mQWF89I
	HXg5AxgOu0TJ0hNsAp9J/2kMmRSxQBSYaubR1CtadqXivU5zER/KSz2h+14OPafJ1RQE+lj4Pzg
	AfGaJdrU7/kZEJ22gYaauTbtoagh7CnVV+dwBB8njSVmrmvAIoDGEXZn9Di7OmgA91hi3sn9+qO
	jBHNIBaBu+zvLDoK+5O7yNTCKQABX8dbt40IiRrmEPAfUE9stun6kxjaNG0GiEzkfFZhTlxKnPk
	gO8bmKg/6OIyuRzIyi9CDuF6oa+IVyizTXRWCgWSnCad4nEj0VCemrvOnmFgf1vYGaHKZs1yAZu
	/UO/tayH/AntEFHFLNhspllZMt1ghxjHhaiOlE9gY93uxS4ENetynzKdMTGwpDgmvWr9QA01s9V
	xyljVV8FSlQ5ChuZGvq9XIV/yzzzx3Hl2I3s41k7DhtF0Jo28IEG0i8=
X-Received: by 2002:a05:7301:688a:b0:38d:2379:77c8 with SMTP id 5a478bee46e88-38d2379a3bbmr15622375eec.30.1798493464453;
        Mon, 28 Dec 2026 13:31:04 -0800 (PST)
Received: from lima-kernel.. ([177.200.204.33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm44023537eec.22.2026.12.28.13.31.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:31:04 -0800 (PST)
From: Lucas Gutknecht <lucaszem106@gmail.com>
To: eva.kurchatova@virtuozzo.com
Cc: shuah@kernel.org,
	jlayton@kernel.org,
	stsp2@yandex.ru,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/filelock: clear the struct flock that ofdlocks compares
Date: Mon, 28 Dec 2026 18:30:31 -0300
Message-ID: <20261228213031.47320-1-lucaszem106@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261228104507.3798137-2-eva.kurchatova@virtuozzo.com>
References: <20261228104507.3798137-2-eva.kurchatova@virtuozzo.com>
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

On Mon, Dec 28, 2026 at 12:45:06PM +0200, Eva Kurchatova wrote:
> struct flock has padding on x86_64 that F_OFD_GETLK copies back to the
> caller unchanged.

I see this on arm64 too. Without the patch, the test failed in all
10 runs, not just now and then. The patch fixes it.

Tested on arm64 (Debian 13 VM, kernel 6.12.122+deb13-cloud-arm64),
selftests built from a79543c10, 10 runs each:

  without the patch: 0/10 passed
  with the patch:    10/10 passed

Tested-by: Lucas Gutknecht <lucaszem106@gmail.com>
