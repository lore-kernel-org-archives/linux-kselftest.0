Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999365;
	b=maAgyxbE20/Pni/S7UuUao7THLIMqbi8pHZVYkOhDM9Y41j0fvLiKPoGx5Jfr6IgS576
	 ne/kUlbC2XUXJumNGnkjyyn/8skqFsS7Fe418gx33mYvtEYxu0ugSU4rw+OgAJZKImNEG
	 scLT6A+3yllvvPwgozc2buQODoQm90KAJo7enOF/Kg/lR+vX1M+SnmQA3s+y6r2BFXKKT
	 JPHrXQoB0HbOSbO46CSZ+NMEuLZDtNlChfAMpcvKNrYGv9Gv8YJId/TtJrk9cedoMB3PE
	 0O82viVWJtc8yXJycfD25HhbKlSPgjknhaCHNejmAsc/7LBrZ8q6CO/0r6rxB7EeLoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oeO8nlF+ygFPNX1j9E+jzXiiHgOEmWkOE+lARil+vJI=;
	b=YK+cQXwFG5vPdhQrO19pAvqD+owYooWwP4TTuS46bJmUeuUsle3uDKvjQ/BqJ3r5lyVE
	 fYG/G7ZDMScW8bNd+w4zMOS6ycIfJRRGo+ciHIJ/V1eKoPmsKyfUxO8cJ7ROFVeHz2oKm
	 uKD0qEowTDYOfSnIp1nRLe5Ihfen3Vpwa19MXM+Qd47w3w00xZkEBV4/fs7v2MNGqU/au
	 mlvbIOkNbcOK5dxpJ0mD/DaD/LaOZ6l1hp1vwCKt1JholbktKW4DAFDcBlcFrjmbicJNa
	 DN6SQfC8WgMpAStkGt3fv4WKYdmQtThBaosW4tnZ5lTm5K79Zv8qqFr/ndAPPjULAfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00RHXZfu;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB5A606A31C
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 00:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB5A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00RHXZfu
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso13285974eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 16:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795999364; x=1796604164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oeO8nlF+ygFPNX1j9E+jzXiiHgOEmWkOE+lARil+vJI=;
        b=00RHXZfui2ANPvudbD+hOE+ZO8ykUALtWKHTQ9rwRDfmqO1gu3HLH6mkNLIO3ccY+4
         LtEKNC53mo1QWOUOTsG6VtP46lz69ngEWuAvP9TJRZHaUwCclcZSoYszJb5BFUp9hljs
         zYABUnH3ZKYyGuti0dh9k6PrTGtSzuHfQjNsKLFYimulKA2jM9JMK7jSS2zKdBvsN6DU
         A6dgDD4KUZf/paMRs4NKoDeatRYB1XsxPX/oJL7avtuyvk4mRjcajMdCCCCKjre33M8U
         ldFWqlOR01QvzFv7P1ala3TSHehSyVPvXDGkOpVLTAg0pwZo/1Chiy0tsuhXWonuLn7s
         H7ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999364; x=1796604164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oeO8nlF+ygFPNX1j9E+jzXiiHgOEmWkOE+lARil+vJI=;
        b=XBhi1gQooqYOnTNIZMRCzpptAtrSlMRuAQDrY6IaYUs4bV0mskQSRNGOD9X9+Wj6y4
         W+LvDoQZbqpPBIt/7Ykovj8RGK4RQEhLFJEhO/0IT53wVtVBjpWwJuuiZZjNRabBLu97
         MZ3tn3ultXGo7WIhCgif1LOt5cQmza5EHxm3LdIARV5bqN6PLYhFeYZzycslp8sQn6dl
         cT36lrPSs82cAegOcgI6pfTe146lJtx1aEtuIZwcX/onINT7to2BJU+TBfz1JTgvMauz
         TQHGfTgRXGZUtxTU2nteJ++UQNI6qET5lFWaEkIJmQyQOw0JVhMDTECPT6DReLV6mo3X
         W60A==
X-Forwarded-Encrypted: i=1; AL+hErFP4fcoZLFBnBFqGMGaPk6RTAIjYh0p1s0xIag0g5FKLzSgsPDYYzBuZ5cvyoBhEXP+mwc58Orodx5E2kHj6dc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8msOX7PY6+cLXozFOXq/eOlRnXPdX7l4V0gsA837vmXVpi9Pyp
	PKUQKT0jg48ekV+uNcEt1B5datKl/QDKb4aQLOtRTj3Qu6wjLyEEGuMoez//L+do
X-Gm-Gg: AZFdTZds68UUzb4sZeLcRNf+Hpi6TBPF19GVFETCASFm+TixeZqomwpv4Ew6HiqaWQ1
	uJ73z2mC71Jom/aE5iwE5zgY4ekqRcwn/F3ylB3HtADO3qab/ZEUZm54DS920qHbR+ihjfsQX23
	kW5gkWEwEYfH98o3nCBUCMMCd8xKVke48qxUpevMMWJ56eXPglaedLDP3GWSvAdDl578sMlnTyc
	Z4NfJLeQ40l1PKzCnQNEr/3V/ARF7LLKL6gVL/0YFCAEhMeJwgO6kVlDDOcDIMQ+todbdw0jL2s
	J5iidWBHjBjpaw33Jys9VNzKuncstUggdywWMKJ35zsXBANbhrwHq8jMJRtn66velXEeDPS/RFd
	Uk1l2WmigS7uldVoPqa7lCxpN/3i3UainVc3oSmTe84kagOb8myN53rt8ewlRcKidqAt0bWEfA+
	5S278LsG5w5yD15hlxSB7RuP0KbUE9jKP22lEbSJhE6cay+h/LEXNLunhurFsJuH81/DJLHabEX
	xz8r2rcr8DEgJLkLUslBhdKsEGA6mRYmN2dge9rbbpuzP1mhNDIqyO50+OC8rlbV0Q40++hY59o
	PEIooECJLtpknqpszJakH9QYHrCyoEELTGa2bx9kEplpX8hP7HvZ7HadQgVgmAIdwFB5yiod11Q
	OwMkB5FSP7zclDFKWaVNzHff3LPZz/uU3wMQN1YnTnEmllg==
X-Received: by 2002:a05:7301:fc04:b0:386:ea31:7123 with SMTP id 5a478bee46e88-386ea318008mr10681685eec.25.1795999363474;
        Sun, 29 Nov 2026 16:42:43 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:acfc:b097:c948:cd8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm88014290eec.7.2026.11.29.16.42.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:42:43 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Yotam Gigi <yotamg@mellanox.com>,
	Thomas Graf <tgraf@suug.ch>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 0/3] net/sched: fix the add notification of matchall and cgroup
Date: Sun, 29 Nov 2026 16:42:38 -0800
Message-ID: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

mall_change() and cls_cgroup_change() do not return the new filter to
their caller, so the notification for a matchall or cgroup add has no
handle and no options. Patches 1 and 2 are the one-line fixes; patch 3
adds two tdc tests that fail without them.

The other classifiers already return the new filter.

Dave Seddon (3):
  net/sched: cls_matchall: return the new filter from mall_change()
  net/sched: cls_cgroup: return the new filter from cls_cgroup_change()
  selftests: tc-testing: check the echoed matchall and cgroup add

 net/sched/cls_cgroup.c                        |  1 +
 net/sched/cls_matchall.c                      |  2 +-
 .../tc-testing/tc-tests/filters/cgroup.json   | 22 +++++++++++++++++++
 .../tc-testing/tc-tests/filters/matchall.json | 22 +++++++++++++++++++
 4 files changed, 46 insertions(+), 1 deletion(-)


base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
-- 
2.56.0

