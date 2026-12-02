Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196762;
	b=Osv7TCOtD2auFkMHt9ncvL8xxlkd6S9Qts+rCkQ2JCwO9g4u7ZyqPTv2EpdwUpw0dXzc
	 36Ew0KKKIbG16HA8+fmz8rzffnZbLIz+pKoHq15Uc2hluJhKRLp4uAeHVWPsZrVREVuKN
	 TYDDVB7GuMxF5508mUK1s8I+QovU02XiEb01puk7T3FTzN3Vxy+UJyz4jw0dY0iNKaDaR
	 jYeIoMRJKIFv6FIebR73oaHbH7mZBOnW08x0/+/oGnrpjqDPw1oP3aQb/WWG0xGS0QOGC
	 aLBBkMknp5EW3ahsOxfePL7ETXZRBLt6GxLT5dDUANJtbVeyrkoAcZYj85uXKeSBvOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ohewp4EVG9WnOMxiAhgmW66prTkVwDFEgeYH9AbjonM=;
	b=vWL5Obt2GZ5kwo3XtfaQ1Q5hTXPFUehlkBoYBOt91NtlwdnembEZlREJMSsDyjVbZtr4
	 SCD1WO0k+lLnD9hTHQ293BUYfiNnbJnl5atyjwDsMuGtnNM3gdWgNVizRgOhYt08+RKz/
	 nQWlplwqxBlovrw9IX7woVWLZA60Ejh8QDaFXt0XTxbS+Ylsn4pc3YgX7mstj/VVWPF0G
	 rl1+hOUkhuIx+wjT7Fzethd2HNFel+UatQtH1zQCKN/J/ploR+hG72w5sapiHVxqFGqgb
	 ZqC92u4IWf/PLqi2q0CpVadQTtvjdlajq1x2ivsI7chkxwolPtBBD5OwHn+T2lLm32g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGcIO4US;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 554DF606A329
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 554DF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGcIO4US
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so4466829b3a.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196760; x=1796801560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ohewp4EVG9WnOMxiAhgmW66prTkVwDFEgeYH9AbjonM=;
        b=lGcIO4USXxiSopFhUJqZb2WOuAQhIQHWv0D3BqXhgXVbCIWU9bEqXwwZT4Qg9tZrst
         8oHTjp0AEob9qNEpbUHL9Wuyt+3gzrDAdFVj0JZ4QR8bUGp8uMTiD2vDfAJuvSUCCI2g
         IpQTfrZOqg1COIIj4XkFN5C6Q18K+ic9GMwtY6Jm6MZRCIlLhBZQsH/pF2YYibmjgbQB
         NhWsV9peGCS/S251fs2qOwnZJCioQVMoSfUsOsw5O4SdqzhaTtdmGiwZR5lwBjCGrn7Y
         iMMBqHxBCTWgW/yhRbhe2lqHHIPpLgLwgnRTo4YwqEp0SvwVuNVQI0q42PnLv351IBsb
         hEsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196760; x=1796801560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ohewp4EVG9WnOMxiAhgmW66prTkVwDFEgeYH9AbjonM=;
        b=G86OhLfCBRi9YYSyDPTCROqRAmHVN1X4OEbCMpDNaRAL8EIiMcKv58Noa/5OBj+tuh
         jD6HWDprUD7IwxN4sQtdbTGqJJL7CLdtYj+sct4FkhtR8MQRT7XlEcLYQDTlYc/HtjsL
         DMOQO0QU4gWjOZz2b3RL9qUMNv5SUpsCUr/RvbHy57qpJVN07DAjSW5SXMdFwbCbZMA0
         Hg9SIfUPufpTskz9zA1Q5iGs2Rgv9P/EmLXW5bKCkkGN7c66HoVoK1wA53h44rS6yy/4
         D++tPMo8NwIpbP1v8zDp79pJ5jaHqeDfo7dohdqPpOTfE90DJbDwKaUgogWP3XZ2Rrd/
         OhiQ==
X-Forwarded-Encrypted: i=1; AL+hErHvRD9Nk2Oj2I/J/TMpVfQSzhVAB+mPJItXeeP76f7fO/+erV7iCJQt4Eld6Sc4jfKy3ChO8raMwRhggzJMeg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CtYZyRpzOOkV0RuqLdQa6iubcG+Y1rLoq7qWSR7FwT5fRKFOS
	dUOEEBF4CU1TMAuQYmgkfCE2zh0K7mYQK0GbD1d8W5FhiyFBDS+HX4um
X-Gm-Gg: AZFdTZeTi3LMrkvOTglxlanU0jazOSd+3H6mwemqnPT4j1qYosJm3yRB8+m7Ud0aAif
	0LdolMaiPL7txyeUmjh52ajFhm1s8QO/60ixhlcsqMPqWPkIkitLeJHtq7tVqzXm0mnk2Xup/gL
	0OSO4wtncaB8VDYfFYLJnXM0wd6qgW5sCGsFiJcLABNzU5hYZeza8wdwsryqfThLXqlc73+2gTJ
	ARKFPmvBhxddKpVi2kcmD1o1xuPXHaEGvIWXTqi+hTRKPMovh0VbA9M842bvbPzqIsEMOGRMXeL
	XWqjyPc5MjohhqJoBYAz2okUKhKuA2Hrvy4VHMO5u2jSJrPqxrqJJhAOIlRp6GvkMHQOJABXyCh
	blTLVgtekgq4W9xgrkWUIM512zIaLLdSytoNPUB4AGiW2qpNjhBMbR99ka7DnaC7/0AIkW4FDNn
	8e49efUdIpYgwu9aY3mfJd3sT+frc1yrQWgMdvP6tutxYSp4mX8a+BUPjKI+dLDI6TnFy4NtH6d
	/JLUc/vZfkHY0BWpTwPkik/q0U0BdEB0TbhHDzqAR5X2ZZCycafNh153G/66PoFg7immg2dvXCB
	4UmxzisbeerJm0HIWb+HsTueK+HSd90QyyaMOSdbMMwYRIpx2yt0y8DE/bKxWTVkinAXA381lJx
	RJQmZyUzC5EUOnylkLdq+c6ufPtgD6F3j5hSyBEev
X-Received: by 2002:a05:6a00:198d:b0:8b6:400d:7cc8 with SMTP id d2e1a72fcca58-8c87c672510mr36828094b3a.30.1796196760513;
        Tue, 01 Dec 2026 23:32:40 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm21170107b3a.44.2026.12.01.23.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:40 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 4/4] selftests/alsa: Test the sequencer UMP system message conversion
Date: Wed,  2 Dec 2026 16:32:15 +0900
Message-ID: <20261202073215.2588603-5-sammiee5311@gmail.com>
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

Check that a song position, a song select and a system reset from a
legacy client reach UMP MIDI 1.0 and MIDI 2.0 clients as UMP system
packets, with the song position LSB first and both of its bytes.

These were fixed by commit edb32776196a ("ALSA: seq: Fix incorrect UMP
type for system messages"), commit 700fe6fd093d ("ALSA: seq: Fix yet
another spot for system message conversion"),
commit 310fa3ec2859 ("ALSA: seq: ump: Fix swapped song position pointer
data"), commit 9d65ab6050d2 ("ALSA: seq: Fix missing MSB in MIDI2 SPP
conversion") for the MIDI 2.0 client, and commit 55fac50ea46f ("ALSA:
seq: ump: Fix missing System Reset message handling").

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 tools/testing/selftests/alsa/seq-ump-test.c | 28 +++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/tools/testing/selftests/alsa/seq-ump-test.c b/tools/testing/selftests/alsa/seq-ump-test.c
index a0855dd451c2a..5745cfd522972 100644
--- a/tools/testing/selftests/alsa/seq-ump-test.c
+++ b/tools/testing/selftests/alsa/seq-ump-test.c
@@ -262,6 +262,8 @@ struct event {
 	{ SNDRV_SEQ_EVENT_CONTROL14, ch, param, value }
 #define PGM(ch, value) \
 	{ SNDRV_SEQ_EVENT_PGMCHANGE, ch, 0, value }
+#define SYS(type, value) \
+	{ SNDRV_SEQ_EVENT_##type, 0, 0, value }
 
 static int send_events(struct seq_client *src, struct seq_client *dst,
 		       const struct event *ev, int n)
@@ -571,6 +573,14 @@ TEST_F(seq_ump, sysex_split)
 			  { 0x3032090a, 0 });
 }
 
+/* system messages are UMP system packets, with both song position bytes */
+TEST_F(seq_ump, system)
+{
+	SEND(SYS(SONGPOS, 0x1234), SYS(SONGSEL, 5), SYS(RESET, 0));
+	EXPECT_MT_PACKETS(1, { 0x10f23424, 0 }, { 0x10f30500, 0 },
+			  { 0x10ff0000, 0 });
+}
+
 /* a UMP MIDI 1.0 client gets the CCs as they are, RPN selection included */
 TEST(midi1_passthrough)
 {
@@ -729,6 +739,24 @@ TEST_F(seq_pair, ump_midi2_to_midi1_rpn)
 			  { 0x20b10609, 0 }, { 0x20b1260d, 0 });
 }
 
+/* the same system messages to a UMP MIDI 1.0 client */
+TEST_F(seq_pair, midi1_system)
+{
+	int skip = 0;
+	int err;
+
+	err = open_pair(&self->dst, SNDRV_SEQ_CLIENT_UMP_MIDI_1_0,
+			&self->src, 0, &skip);
+	if (skip)
+		SKIP(return, "UMP sequencer client unavailable: %s",
+		     strerror(-err));
+	ASSERT_EQ(0, err);
+
+	SEND(SYS(SONGPOS, 0x1234), SYS(SONGSEL, 5), SYS(RESET, 0));
+	EXPECT_MT_PACKETS(1, { 0x10f23424, 0 }, { 0x10f30500, 0 },
+			  { 0x10ff0000, 0 });
+}
+
 /* UMP MIDI 1.0 to MIDI 2.0: the bank select CCs go into the program change */
 TEST_F(seq_pair, ump_midi1_to_midi2_program)
 {
-- 
2.43.0

