Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172002;
	b=tpJkfcu4bKDTM39owM5oIQxrIHaqSCKsl6D2xLnZuISGG323/bjxS4NE6wCjTqzRCaS0
	 UEPjU+o2ssO+ycGzzVDsXsyXtm/7KgnjFQZRqanSlsCyz5haGazUwJCjYs+2961Jv9irX
	 s0AyI2MCWTp5fIxEqRyuD+xeEMRDvAz8grq1JffsnYgyfteH09M6t0XTA3O9vkGEDj5c1
	 nRLFZXx4kckZGQt7OCvWx/myZ4ZyCpMMHrC/xZSe5THyaSTSmzZQXku6pC5lvze3GVbVq
	 SoToVWnVslmRznwGJ1CYEdjtfcB47WGsNqSCfKP3iCND1wiIeyNZLUVyfTaJoXLmapA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2M4pFkIUq3m5Fnp83ium+81PBd1Q84Xa6BEogyaCatM=;
	b=phueayZpcb45MXlBU5v1/Yf3EpbWvqJxdweDfkirxiyay2AlRKWDwmFjmegm7BGWacE/
	 owVN88wejnVWE1etE6Jc/j8vRY/FIqpLXeBDj231crUUJFJNQLPlGNRSQxTvLSCuQkxrX
	 heG1myHh1cAgh794V7FsFIazLLTad0nnXJ6yz467wa5rU1IC0sYLvCaJ8MjmI6U5RtM6L
	 9N1AVopyp02SmCs83VOhiv6YgdD9MuY/+Jeywixa/VWCgWU3I3bafe6kdPvsmOCF8210K
	 wPljKasVILK0dirWbb1SvsNfHZBWwJ12X0XJW0zXyfSBrsr5WyO57D/5lIICWBlyaCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ELaXSffb;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CA9606A682
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 00:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4CA9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ELaXSffb
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57ea02bd004so3449969b6e.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 16:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172001; x=1796776801; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2M4pFkIUq3m5Fnp83ium+81PBd1Q84Xa6BEogyaCatM=;
        b=ELaXSffbihgy9kKmdIByI6bCF1Y3NLcO/qyTaD52+sRe5mLH6UlcZcnMw97hXkao5E
         JegxldKqah5aIzivIjF/Z5FNRlgIpuQExmAe0m66PTOdJiWjZRJFllhHO/Ft7CAgmMbY
         jae+l7+luQ11dcCYY3NIsOInHSf5ljjtuVxu1qJzoy6oTvJ5XGH4bkRwDfKT26UOP4N8
         wQfCsLTOxeD5hGCVoK+48xP6xbghL79efUFfbM/uof05dyZeCOGwWJO1+/Na1I+NOMLv
         ZATrwl2yCC8AfTK7u467RsCDu+3k6bX3DIHzGAZzVaANlJinOwFmOQ3za+7xNE3oUSqY
         au4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172001; x=1796776801;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2M4pFkIUq3m5Fnp83ium+81PBd1Q84Xa6BEogyaCatM=;
        b=yyRjquNtwpGWFlvzwZezkvgoDVK2mPqXdZ1KjV01at4K5u3uUWLoBljU4xTqzR9NIL
         PkzBe+2vas58PAzvSszYSBLXVA8vY9FRXJuHbZwDGFmEV7yCBv72UOJGYEwBBtLa+H7H
         fC/wyxfJ8BdkZisL7lc9xNm+MSv+Zv38cLNEm4bWo4qd2GgRAL25Ucycs9IxeerLmhEu
         XGwB+By01UcC7LA+T2HiGzZFcRRXFcS6yWtadKxwsgmFVRUqM0Nr3etHhCcmSHm/4Gv+
         SNJl9loiFYvpX2qnf5TgXBpz7rkkdnRwugiqwNhoKO4AD6uctKLSQ/SXW8yIBLrTf9hw
         ds2w==
X-Forwarded-Encrypted: i=1; AL+hErEi2IGmw9U5xP3GWuJ3ZDgZ2ArdpyNy2dJeJKbG5Uv334C26F91itCVsUyvDeE/zJzjz3gfCYEX8kIX6JHH1TE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AuqFcj2+MApbRFiXzfc+QoJYz7BMHT4DHzGkzKXBAKJa81Tre
	NZS2ikH8BqMkzfmlb2Yl5e8UiO0qjtSSCADXT5haKZW/qEQAAGh9X8XiikApDzvhrcLidGdZnVu
	qnWs1saHG4wkn3g==
X-Received: from iocow9-n2.prod.google.com ([2002:a05:6602:c5c9:20b0:9e3:2593:86f9])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:16a1:b0:572:d0fb:ae64 with SMTP id 5614622812f47-57a0bb6f16fmr38049527b6e.54.1796172000719;
 Tue, 01 Dec 2026 16:40:00 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:39 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-3-dmatlack@google.com>
Subject: [PATCH 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
From: David Matlack <dmatlack@google.com>
To: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
run-vmtests.sh reports it as skipped rather than passed.

skip() exits with KSFT_SKIP, but the EXIT trap then calls
ktap_finished(), which exits with KSFT_PASS since every planned test
either passed or was skipped.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/vmtest.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 70a8d978077a..6cbee44cd27e 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -50,12 +50,20 @@ EOF
 }
 
 function cleanup() {
+	local exit_code=$?
+
 	if [ "$KEEP_WORKSPACE" -eq 1 ]; then
 		echo "# Workspace preserved at: $workspace_dir"
 	else
 		rm -fr "$workspace_dir"
 	fi
 
+	# ktap_finished() exits with KSFT_PASS for skipped tests
+	if [ "$exit_code" -eq "$KSFT_SKIP" ]; then
+		ktap_print_totals
+		exit "$KSFT_SKIP"
+	fi
+
 	ktap_finished
 }
 
-- 
2.56.1.911.g883d8bcb20-goog

