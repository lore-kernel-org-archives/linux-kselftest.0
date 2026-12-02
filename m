Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196755;
	b=iKYOQ0MLBQ4assJlZxvWwaafHguzgd+bLuJqMZbvtBWMMkH572JPV9QKjQL6GoTrY3rC
	 WSfMMtUUp70jrAZcNIgJXu/izKToRUNw4MfVuS3quOOW8Y2wCPcZ1M7JHVhMi4GN2DaEM
	 Yvb1x6O9F48xXza/6E/iGGY5HmuecmS6aqJoP9lvC6bHVL1RHNqAD2oh/c011X0DVt1RO
	 nfQhaZIPZF8/+RvdgLgAq22yhd+j5uALPX61yKIloqoNtfRvC5gWrnq0BtZ+yOQ5QllWz
	 wwj4VHX80qU8IaPGTgaCDqwAXBXO0SrsfCq1VQoJ+gWe1Qfyscr03iwEKqekQ+oQTyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iHBLiCkmHEenGWyHmkeiKNmCFohCsUOL0nK9J4dPvoI=;
	b=Z8A7LiVFnV7F/9ZJ4Dv6zMvQoSczKavcbrxwQvUs1twSMU67wTi38G4PUKmBEaQuWxYg
	 wNYRYjIapkYaFQgduYvqQ+86S+F2WK/UnjGE2yQdB33LH+hLBEEhQtbtfk/CIiMWYkzms
	 plOKGtP495FvcrLdmS47+/OHCOIlDjCa2qjw0t9j4aLlYbjWyxuByCbs16hAsPyhjqvav
	 h4tSOK/tG0D569EzFD1fNhNEfJe+z4qeFxBMw0G9QjbInfT991ystGLSz8GjetAnoVckO
	 0dl+AWe84LiAqW8ClhiPK2Hlp9/p+10ZnlGGphEYG5YgsXBlWx9SZWsw1abRD4OBciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL8LI5Og;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF5C606A31A
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL8LI5Og
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so9104801b3a.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196754; x=1796801554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iHBLiCkmHEenGWyHmkeiKNmCFohCsUOL0nK9J4dPvoI=;
        b=qL8LI5OgJ/J2XwePobfv1kVvK8o5+yZ7dfbCP8uGYRmdIvo4u1z8v6VKu6u7YfRV6Y
         u+n4ROawLwYGA9Q+vRb313oo1muW/5tbIIyLa1BYH8S0Fgr9P+2CpG6tN+G2MJD1YHPq
         F2NCyIofTgs8Ak9bRwGZpufrjNzjxZEAidzYEqfJAZfWK/mzgWixQvlO/36MYGfyKS95
         U9NnB8boLlz6b8hvcsfqBzU3hex+HuEE/ObrfGv9G4n+gnY+8GkLQC76dhEFtlHrHN/q
         em6RtHwt/kkVkByp/4da1Qv7KUwQqOzDDz0SV85OmJEhkjxIWZBsIxSWUksUgOF2w5j5
         SlSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196754; x=1796801554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iHBLiCkmHEenGWyHmkeiKNmCFohCsUOL0nK9J4dPvoI=;
        b=sbxRzUXqUhU9O/rz9mz+ek+UGTLzkjz11NlkbaWbgfNuH+v3FSR9xqFallheAv0yOO
         WFwEKf+f5DtrWWfC5wOeNM+aicaaxmSP3iJzwZcFbFLQCuhOpjb3kvY8C4+FzrFWsmdi
         RcOhb4tyZ73qlmiPh3v+ZHJARciVqsLW6hARTq9SI3ZTCWUhoqQrB2ChSYjl2lrGNJlP
         5fwu8ElH5JiqdXE7ZefSZ2G9pAa5OF8P7kngiZqffzyKJpVVlJIWvKInQ5RA0ggvfSBC
         k4a3LHpnfyRgKP2PLBEMa9CJq62aqhmUYPEbmqi9ufsN2HqVjF+4+rsCSXUcrqbtfP69
         yCuQ==
X-Forwarded-Encrypted: i=1; AL+hErHYksmnhCSH7odjpvsk22kimHMW8SBREQ3mkbxWY9QsO08LwgML6Bo4slUfKipORUcMH8tjU71wTywqvOrIBko=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QopXK8BYt4sbHQut1TsEO8PR8MbOa+Fp1kUFnjwU+bEGC72Lu
	HbyiLs9QNrlz+UzU4nJDZELrfvN1TThV2uCbE1etaxFZMd6HJb6Zjzvk
X-Gm-Gg: AZFdTZcRlnIiJ6l4CUWKFZQu4aU+JshbEb2xNay+rPmG6BiPzwz5h5g5uNmody83XoS
	zS+f9syUyGZWBH1jjTR6NxL1Xjec8gjlvPm6+7cdCl5hcGqQpWhF6Q1uYGK5K8xoM+IpfgLyj7n
	DUsd/JT3cFQVP6VXd1OOAbkya0bRuzsoYOMhb9FRDSsXzv+rU8XJgwdDAv+/ZsTMC66QNKmc1tt
	dttt8HM0JHXBHygGRYJR6nuNz6kiSjQZog5qfTCp3cVkFwSY5MqlUVymTLqvt3dEaTlfZZltAiB
	6Stz06mWgY90MMsenypOF5ZeXjo30Xv5oZtaqCdefUZsfXPwZx/Kmk3f9RHB8vyohMuLb+itrjU
	q/6+C7vpD9bPEjReJHd7HBDg2qPGUQ5STojMUaEQjgeFyFRIg9DaI5+A55Kr6cNGB3dxyMFhx40
	PJOb5GzAKXVaJvw6u208uN+L3M8criOjdpmetu6ZbOa2YITj0e2lSEmRFGZvUtqilzJc4ty/t0y
	AfTFLwRuQ8iG+UjujNd4PFF+hRDXPEp/0wjq4g6/ErO56pyxOs2iAFKeuocQnscdNKiB+jUmBCH
	Wtc31CFR76KEvC1N10Y7hoJFcE/UVyG1tgDlHOj/sJx0n/ih83bIBj0utNFlrEonoRhSjewZtIN
	qrczlr/9LQuOCNlWTDjfSa9FKzfXKq5u3ZvoQz6WV
X-Received: by 2002:a05:6a00:b48:b0:89f:ed19:f093 with SMTP id d2e1a72fcca58-8c87c864e92mr39743978b3a.34.1796196753761;
        Tue, 01 Dec 2026 23:32:33 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm21170107b3a.44.2026.12.01.23.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:33 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 2/4] selftests/alsa: Test the sequencer UMP bank and program change conversion
Date: Wed,  2 Dec 2026 16:32:13 +0900
Message-ID: <20261202073215.2588603-3-sammiee5311@gmail.com>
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

Check that a bank select from a legacy client goes to a UMP MIDI 2.0
client with the next program change, sent as CCs and as CONTROL14. For
the CCs, also check that the program change after that has no bank, and
that a later bank select LSB keeps the MSB. The latter was fixed by
commit a200df7deb31 ("ALSA: seq: Don't clear bank selection at event ->
UMP MIDI2 conversion"). Also check the bank of a program change between
UMP MIDI 1.0 and MIDI 2.0 clients.

ump_midi2_to_midi1_program fails without "ALSA: seq: ump: Don't leave
the bank LSB in a MIDI 1.0 program change".

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 tools/testing/selftests/alsa/seq-ump-test.c | 64 ++++++++++++++++++++-
 1 file changed, 62 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/alsa/seq-ump-test.c b/tools/testing/selftests/alsa/seq-ump-test.c
index 7030d061dfae8..f2051777a9dc5 100644
--- a/tools/testing/selftests/alsa/seq-ump-test.c
+++ b/tools/testing/selftests/alsa/seq-ump-test.c
@@ -4,8 +4,8 @@
  * packets between MIDI 1.0 and MIDI 2.0 clients.
  *
  * A client sends events to a UMP client, and the test checks the packets
- * that the UMP client receives. The converter keeps its RPN/NRPN state
- * per destination port and channel, so each test uses new clients.
+ * that the UMP client receives. The converter keeps its RPN/NRPN and bank
+ * state per destination port and channel, so each test uses new clients.
  */
 #include <errno.h>
 #include <fcntl.h>
@@ -232,6 +232,8 @@ struct event {
 	{ SNDRV_SEQ_EVENT_CONTROLLER, ch, param, value }
 #define C14(ch, param, value) \
 	{ SNDRV_SEQ_EVENT_CONTROL14, ch, param, value }
+#define PGM(ch, value) \
+	{ SNDRV_SEQ_EVENT_PGMCHANGE, ch, 0, value }
 
 static int send_events(struct seq_client *src, struct seq_client *dst,
 		       const struct event *ev, int n)
@@ -482,6 +484,26 @@ TEST_F(seq_ump, key_pressure)
 	EXPECT_PACKETS({ 0x40a24000, 0 });
 }
 
+/*
+ * A bank select goes with the next program change only, and a later
+ * bank select LSB keeps the MSB
+ */
+TEST_F(seq_ump, program_bank)
+{
+	SEND(CC(0, 0, 1), CC(0, 32, 2), PGM(0, 5));
+	SEND(CC(0, 32, 3), PGM(0, 6), PGM(0, 7));
+	EXPECT_PACKETS({ 0x40c00001, 0x05000102 },
+		       { 0x40c00001, 0x06000103 },
+		       { 0x40c00000, 0x07000000 });
+}
+
+/* the same with the bank select sent as CONTROL14 */
+TEST_F(seq_ump, c14_program_bank)
+{
+	SEND(C14(7, 0, (3 << 7) | 4), PGM(7, 9));
+	EXPECT_PACKETS({ 0x40c70001, 0x09000304 });
+}
+
 /* a UMP MIDI 1.0 client gets the CCs as they are, RPN selection included */
 TEST(midi1_passthrough)
 {
@@ -640,4 +662,42 @@ TEST_F(seq_pair, ump_midi2_to_midi1_rpn)
 			  { 0x20b10609, 0 }, { 0x20b1260d, 0 });
 }
 
+/* UMP MIDI 1.0 to MIDI 2.0: the bank select CCs go into the program change */
+TEST_F(seq_pair, ump_midi1_to_midi2_program)
+{
+	int skip = 0;
+	int err;
+
+	err = open_pair(&self->dst, SNDRV_SEQ_CLIENT_UMP_MIDI_2_0,
+			&self->src, SNDRV_SEQ_CLIENT_UMP_MIDI_1_0, &skip);
+	if (skip)
+		SKIP(return, "UMP sequencer client unavailable: %s",
+		     strerror(-err));
+	ASSERT_EQ(0, err);
+
+	SEND_UMP(0x20b00001, 0);
+	SEND_UMP(0x20b02002, 0);
+	SEND_UMP(0x20c00500, 0);
+	EXPECT_PACKETS({ 0x40c00001, 0x05000102 });
+}
+
+/* UMP MIDI 2.0 to MIDI 1.0: a program change with a bank is three messages */
+TEST_F(seq_pair, ump_midi2_to_midi1_program)
+{
+	int skip = 0;
+	int err;
+
+	err = open_pair(&self->dst, SNDRV_SEQ_CLIENT_UMP_MIDI_1_0,
+			&self->src, SNDRV_SEQ_CLIENT_UMP_MIDI_2_0, &skip);
+	if (skip)
+		SKIP(return, "UMP sequencer client unavailable: %s",
+		     strerror(-err));
+	ASSERT_EQ(0, err);
+
+	SEND_UMP(0x40c00001, 0x05000102);
+	SEND_UMP(0x40c00000, 0x06000000);
+	EXPECT_MT_PACKETS(2, { 0x20b00001, 0 }, { 0x20b02002, 0 },
+			  { 0x20c00500, 0 }, { 0x20c00600, 0 });
+}
+
 TEST_HARNESS_MAIN
-- 
2.43.0

