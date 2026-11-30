Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028860;
	b=2n62J/3NXIMDra2IM32NUPaP3tePS0rGt6sQJDfNjRWsB1bCFJL78HR952VAZs/vYXXr
	 DhfYPRbEaFx0pbQTLzffnK+0SSG5E+vfUH3kCrkIArvmkswGhenps3Yal6k/YGlTbTzF2
	 2yp90nbVun452Qo4VgnMIPfEpY0ZclqsqL20/bf0RlIjlX0GLWsJGyDxw7hHlHcJjGImW
	 X2CS3BPBVqloZHYePN/2FDX73EljyZLQUZCtwXDVmHvTDAkWDBFPYIY3gunDwFp8/339t
	 FedpIU0Um3ftnmN/mMC3Fl0iv8E9c8UZxxtpsy5Au1pKbLJ2hllaJoUwScXjYEq9fKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=daio6VLncmOOROsWLcw1j/D6nYYtkd123n9Lq6I6rBA=;
	b=gZJmhL9Ab0FRskr5LbsRZviEm6n4wmBqwZleF/utBoBdYxGJzkr6LiCiSUJPsUExL5Rn
	 3GPHWT2lcS5Edy1AgD2/OfgR0tnQbjI3mqZuBD6lAnImRIPKsllOnOqtF23AdTid/symm
	 tN3dgRA0nyAYGRsowKCqNZZgxiTROx/m6qnA1MNmqafkGJg20jvrZSscz0Qu4P7Me2X29
	 2OCsz4Ml2gVRzycp1N1+jlkklR4QBBan6D6LZITd/dd6Kq0Agynl9TPLaalB/H4QvqYWs
	 aipDMgkFwjRLbM0G0sFvh1oNQcGfajZEBXlp3cxn5zgg0TMjwDG69an22wqJu6TNjQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqh1A96t;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B951606A320
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 08:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B951606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqh1A96t
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f01f296937so75140235ad.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 00:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028859; x=1796633659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=daio6VLncmOOROsWLcw1j/D6nYYtkd123n9Lq6I6rBA=;
        b=kqh1A96tSusEZuv3ut1Hw2i/6A52fnAt6Gf+rJmvzokUqQRDRFv41fHO5rDlGtIMWa
         g1i5LbelepUx05POeIDWjoVZUHAZwEyI8lkM1NRN1UapZo4BKjObNCK40Z35LvlrZQ42
         8XBZNrcdwZav7pP0y9OiUHPaWEd3bzQLGT4ll0fEU5ylj9nXYyw7ov55O9YO7hoI/EMl
         CC2xuGk6iYgi1+3RaevBGdioidLT1M62CHm0iwMn217ELES8m7GN+c6kb0XJb6dZlzHz
         BhwKJUkqwc6f7NGKqXN9pnbHnHG3Og+u7BfNbraoQkLTFE93wnkasbT7YN/Ym3y3+09/
         jCMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028859; x=1796633659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=daio6VLncmOOROsWLcw1j/D6nYYtkd123n9Lq6I6rBA=;
        b=HPYLAzzOJFjhFp3OcUFbw8m7aaoFOUE2G1uc5Gke6nN4uHkAgRUv204DDpfKlTWx+p
         KyW76dALjD+4RCPfSUJG63g0zF/0yXJXNo42fka7Kfh+g7SWxKKM+IaRzjZeZseBAaj9
         hBoZbSi73wgtiHt5/dRntdHjnnRKPPpT9MJvYHN6J/1hTNllfhrBVjh6vKHaBWJHTV5x
         DmNC2cb+zhEDFDIE2NUWQGBUx/3199ItWB9E57d8xMdLPqf0xwPioqXAoZPGBmzgVCm0
         gskNhcGrFwxo+CVEiAtVbjKzECvb5ajNa2Nlpis7oXJ6pxSiOdZh3dxDyQ2BgeXV4NzK
         UoQQ==
X-Forwarded-Encrypted: i=1; AL+hErH4SBIq/wiGb6MTo2jpYM8Wtw7ZtIkbtM9/BmiTrXBMYFDtALOUZlgua4WVIc87HGgsTlof86lcnAyz2I3iJAM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4ggMDs32lJRWbgbVxRke5TMYjXL24ct9OlQgsAfEsKYWdEEJF
	rBTUil1dhsRRFkWEbtG3Uwsm1Jer9aKVrRK+gFtPgKb4rcokg4qbdwqQ
X-Gm-Gg: AZFdTZf0blC8oQbDWFbRU7c1AkFZS8V6zQZu9e2v2zYlqe63Z0QJF+CgcKSH9GfN3jO
	QfTTU2OJGZYZ+zR791igrTzl90OJIcCU6r+OvtY5RYrdsJOjhPBXj54/TTio1HqTtk0gDrjNmba
	ZfqKxf2wGRrqFVvsrSsl/+5OyCebOBPEIQZ4TxotNFqiAtvp6G/2p/g+OZsvYy0p+bdMRxRzHX0
	V9X6z3nLUwP+myrKT186hFWIbNguBLK9d9fMUHyaD4yeePzyS+c9pOftcaMZwAzG02dD2e/+d4k
	5Vmkessq1kV8ys7jAgp0iDnGb9gAlfodFPiChiO0JFj/4oOXcewQYtHLcVpmXIQqZtz7lCsaZMl
	Swa9AcPgCTKxGIXebWesogEghBac4vySKVQyN4M3lZWrKbbJ1ZLAzuWdc0WShCVUlLs9puUCevq
	MIiUg/IO8Yt4BEFcJ6U7M0HhA+Z8+a7KQbSiztaEydruBKrKbJq4Gbbr8M2+X7zgJQwIVoYfsNo
	UH4J7/Hri3OBXAB3iCJq2W9YOPdvNyZeGBDws/BRlx188cNIPay0gnJf+lAz55aT4YpkdzZvoIg
	PoOhYmAuNjsSXVWmXbfTAUCk/ydNQ+r1RlTpJ8ery83xzPp6c8Zupy34Gl/iwkHUekq2iItsAaE
	iC7oHTfAT8ap9n0arVmaiR0IYenxjdQzgiYTPl5Pfw2U=
X-Received: by 2002:a17:90b:3d4d:b0:3b0:9162:948e with SMTP id 98e67ed59e1d1-3b41c905a3dmr31577551a91.27.1796028859426;
        Mon, 30 Nov 2026 00:54:19 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm51425418a91.4.2026.11.30.00.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:54:18 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: broonie@kernel.org,
	tiwai@suse.com
Cc: perex@perex.cz,
	shuah@kernel.org,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH] selftests/alsa: Check that dB scaled controls are named Volume
Date: Mon, 30 Nov 2026 17:54:14 +0900
Message-ID: <20261130085414.1348615-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

control-names.rst gives Volume as the function of a control that sets
a gain, and new drivers keep naming such controls "... Gain" or
similar. mixer-test only checks the Switch suffix, so it does not
report them.

Fail the name test for a writeable integer control that has a dB scale
but does not end in " Volume". Read-only controls such as meters are
left alone.

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
I checked the control lists in recent mixer-test logs from the LAVA lab
at lava.sirena.org.uk (8 boards) against the drivers, and found none
that the new check would fail.

On a Dell Latitude 9420, "rt714 FU0C Boost" and "rt714 FU0E Boost" from
rt715-sdca now fail it. The other SDCA codec drivers name these controls
"... Boost Volume". Nothing else changes on that machine, and the channel
map controls, which have a TLV but no dB scale, still pass. The DMIC
Boost controls of the older rt715 driver would fail too, and
alsa-ucm-conf uses those names.

Tested there, and on HDA and snd-dummy with two user controls that have
a dB scale: "Injected Gain" fails and "Injected Volume" passes.

Prepared with Claude Code (Claude Opus 5.5).

 tools/testing/selftests/alsa/mixer-test.c | 25 +++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/tools/testing/selftests/alsa/mixer-test.c b/tools/testing/selftests/alsa/mixer-test.c
index 966ef83354b9..eabbe8dfd1c9 100644
--- a/tools/testing/selftests/alsa/mixer-test.c
+++ b/tools/testing/selftests/alsa/mixer-test.c
@@ -490,6 +490,21 @@ static bool strend(const char *haystack, const char *needle)
 	return strcmp(haystack + haystack_len - needle_len, needle) == 0;
 }
 
+static bool ctl_has_db_scale(struct ctl_data *ctl)
+{
+	unsigned int tlv[256];
+	long min, max;
+
+	if (!snd_ctl_elem_info_is_tlv_readable(ctl->info))
+		return false;
+	if (snd_ctl_elem_tlv_read(ctl->card->handle, ctl->id, tlv, sizeof(tlv)) < 0)
+		return false;
+
+	min = snd_ctl_elem_info_get_min(ctl->info);
+	max = snd_ctl_elem_info_get_max(ctl->info);
+	return snd_tlv_get_dB_range(tlv, min, max, &min, &max) == 0;
+}
+
 static void test_ctl_name(struct ctl_data *ctl)
 {
 	bool name_ok = true;
@@ -516,6 +531,16 @@ static void test_ctl_name(struct ctl_data *ctl)
 		}
 	}
 
+	/* Writeable integer controls with a dB scale should end in Volume */
+	if (snd_ctl_elem_info_get_type(ctl->info) == SND_CTL_ELEM_TYPE_INTEGER &&
+	    snd_ctl_elem_info_is_writable(ctl->info) && ctl_has_db_scale(ctl)) {
+		if (!strend(ctl->name, " Volume")) {
+			ksft_print_msg("%d.%d %s has a dB scale but is not a Volume\n",
+				       ctl->card->card, ctl->elem, ctl->name);
+			name_ok = false;
+		}
+	}
+
 	ksft_test_result(name_ok, "name.%s.%d\n",
 			 ctl->card->card_name, ctl->elem);
 }
-- 
2.43.0

