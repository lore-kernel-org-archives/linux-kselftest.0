Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196750;
	b=P355ykxh3i7s5A7GgnsF4iXbZ9oW0FUvJlA2LtZDFBleBLPMk2+gFNoQe0mQigguj6VK
	 mva1gE+fJiIgETE49QLjgMu/ebM56uGWtHlHVMyPS1sWAY05nd64P9FurKezaYp92MHD/
	 kkXYQEqEMqEwB+fChF8cFQajopY3BGEcVfXfQ4nVvsNfGYsOb7CRTbgeS8hADEReORea3
	 QxOsIZnp7l7D+LAPwBKMYr7OcOPTp/umS598r1oU1wGtvD9vz8OjDZGvZ1k6KWEBt9yOq
	 4JxmQugM7cHgzPMBI5Aw0+MIozFZA/pTTPeYY04FUW+gqXdfb+loWriK0KPMe6563cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Do7nIoqFcQgUl6NEdsrwogS+slDX8BnDrO5vF24Pg6U=;
	b=Ey075HW1YfGhwMEDpmIIqfsHk2wcb6YPfCZUL1mTR/Gm3i239AcMnj0To9HnRX/A5qeN
	 088Bcik8L4ZGghJY+osIbU+zfOxSQ7OWFh6wAtInI4t9wEJKiq99ixiF9H4E9H7z1MIdi
	 rPjapO7bYsV0n6edZ3H8XKPtiEPcDVpSwgikB5nclVW5VnRRtWrh4SpUq9WSe/Ly27Mt+
	 zViVquGXOfioHSRiMYMULI+BKc9N0+kp6CX1fS1o8ldVTuBtfCw9lVz77nUrN1/nml8I4
	 ZaWZYuOvObnWY+EgrpveWeQHpAjDnc3TYkjBrgF5QuImAMlKwrFu4v0nRvUt1pjrTSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIoCfgzp;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5241606A327
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5241606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIoCfgzp
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b6b22be970so4823032b3a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196749; x=1796801549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Do7nIoqFcQgUl6NEdsrwogS+slDX8BnDrO5vF24Pg6U=;
        b=hIoCfgzp9rbN3VsEKs0wpEaIxa/eHWIzjZRieMZI3TCjQlkchjI9ZtShALQh4bjdV9
         wdTk/fQBvZp5rsHbYOYdguM2JFuyunTnw1u0u8oCnyJbE3DAu3KQZUtu+3D6ArkA6VTS
         bRRUSn5iSxXKsen887KbDD0ihWJUvenlRxmTzhzoK4XvkjivTSQpTpp33ngAnKadVTzP
         7kDPz2SxEgCwMi5stVcYpmQE404xHJKcTvUqz69CMpQz2CL/xr4aUL6iaz60pQTdpSHY
         m3gY6DbvDBglfX2cZXQvb3MeKisWO6x9/9qWmh8NxySPkc94auXXycoBYrp5oyUWzR+s
         lmjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196749; x=1796801549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Do7nIoqFcQgUl6NEdsrwogS+slDX8BnDrO5vF24Pg6U=;
        b=I7fLxEVEOTli9cp9FWwj+v+fMKWzpOdUVeuPKShIcCTm9Ja600TCVVsJSh89iuRkNd
         5WbVWMHvBbhntxFt6mnU3Y2u5giIv6GPP01qmKnYJJiQVfK7qmv77aq82h2lUSHSdchK
         70h4hhQMuuNBe1BVzgRA+9E90HN5ZJx3AflwJvbW8WuFd3Hjrre+Cmog6of6ifEriKHz
         DEmMRlgE6imMKGJREvFFnZFk0savoMiZxZR/UfnjKNGTSkrssr5cWDOGThGJOUmS3Xbk
         V1MWsMgH7pKHF4B40SYmDVOAxjlR5pv20VG8Yw+og5X73Ki6iRpc6qP9Ws7zFBqnMSiJ
         LG3Q==
X-Forwarded-Encrypted: i=1; AL+hErGM5hMG6JuFWVNex//smW10ejGGSpv0dIXHCeSFTBRCZWWk+Gz2l/0UK2cSmV0DOD6RMHDt4vmW4EMVN7Lr9dE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6VvJ9SJYZAQeKa8ySPq36lXFRa6Q6rd7WDoGQnbxSM0evGy3E
	ja/GkgjMilXeC3F+3OYAaztpVe0qM5cELtq0FVUUAhKPrFkHSRnp1Boi
X-Gm-Gg: AZFdTZeWc5jWJ/xEW8a7Y2/Lwmk9dNsvd+qyNHKtafj6yJaERgxJ2hs2SwU+suyzVNH
	R6GkvXVNaJoyqbvGK+vVTL/LslS9qSAeuGtNraLi4+woyb0mHSp3rslJfBQgT2ZBtikMRBeXc2V
	cJzpTHUR20v8TbDRWjHNQBfSDLi1TOSt19XfPPbJZIsigwPzEK4b/ucaBSnFCaEsiMjIibldah6
	c8AbTtB+nzGb5+BTNgJ/SZ7kwXNXA/Q8suXNiZalimTTWG8GtXDQjXcm8Ep3ad5BodCnVE99t10
	mcHh3oW5sb8hywNLey5/W8byuFj21/FpEGPlX06516700hwbkxtATspmrZXntSnw6T+TyIlANaG
	q2+1teT2m+zj+KATOCtdeqO7u6sEiUlrnGxHzrcGuQ/vXLD7g7J0KZNleRFQyEWzpdu7loUlDdr
	HdU77mjaroCmigH47BISmSh5L0eArraJ16GiKR1CX4ouyhxlCHRyjGEnq9ylJBH1Sz1DkH8F3kz
	JEbUldJKv0sHWIXlWGyLggmmEMxrlA9UrBNDCmo0RD1lxktWQZA8xFi+4iQuLd1/ZBgSeJVnmLR
	pydmE17PLrh5R9yrExAbO/T6lul4EZSU6bUNmMnkc0d0PZA+aG2veppnghLq+EeEi2NhDGEYZj5
	DQvqQwpM83OCU2SJ7r8NUk7LEPCdqF+hFKrcx7y6t
X-Received: by 2002:a05:6a00:2888:b0:89e:89f5:18eb with SMTP id d2e1a72fcca58-8c87baca1a4mr38317118b3a.15.1796196748954;
        Tue, 01 Dec 2026 23:32:28 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm21170107b3a.44.2026.12.01.23.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:28 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 1/4] ALSA: seq: ump: Don't leave the bank LSB in a MIDI 1.0 program change
Date: Wed,  2 Dec 2026 16:32:12 +0900
Message-ID: <20261202073215.2588603-2-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202073215.2588603-1-sammiee5311@gmail.com>
References: <20261202073215.2588603-1-sammiee5311@gmail.com>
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

The cvt_ump_midi2_to_midi1() sends a MIDI 2.0 program change with a
valid bank as two bank select CCs and a program change, all built in the
same packet. The CC data byte is the reserved byte of a MIDI 1.0 program
change, so the program change keeps the bank LSB there:

  MIDI 2.0: 0x40c00001 0x05000102 (program 5, bank 1/2)
  MIDI 1.0: 0x20b00001, 0x20b02002, 0x20c00502

A UMP MIDI 1.0 client then gets a program change with a non-zero
reserved byte. Clear it before the program change is sent.

Fixes: 8a42886cae30 ("ALSA: seq: Fix missing bank setup between MIDI1/MIDI2 UMP conversion")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 sound/core/seq/seq_ump_convert.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/core/seq/seq_ump_convert.c b/sound/core/seq/seq_ump_convert.c
index e76fdb54df175..602afb5a0f285 100644
--- a/sound/core/seq/seq_ump_convert.c
+++ b/sound/core/seq/seq_ump_convert.c
@@ -520,6 +520,7 @@ static int cvt_ump_midi2_to_midi1(struct snd_seq_client *dest,
 			if (err < 0)
 				return err;
 			midi1->note.status = midi2->note.status;
+			midi1->cc.data = 0;
 		}
 		midi1->pg.program = midi2->pg.program;
 		break;
-- 
2.43.0

