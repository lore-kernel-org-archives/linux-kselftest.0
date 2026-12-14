Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273020;
	b=clOddIanc1y3sKt1px2RBmJ6zsW5geqtkJT/MhTmWDwC2nC7hTe0ZGRTQy4o33E45pb7
	 SImb1X9IdVxXEGwkMZaN985wpEdFtISoKBrb2mgkc43JW6S1GBjo34FP9C4wGgccsm4xw
	 RIhHPf/7dFHJHNouyV4QnNhvB7GnEzux4qe2Q6nYjnPlCB0sXQ+XMBH1BXUSDm0VpV0FX
	 zGTl3M4qFcI9hEO0M8m6hd4nxh6ImeHIdHFvqOm4XH4WUMqqOzZ2hCGCthR0HGwtz2Cqm
	 LhgYNF27yNeIlWsYZm4Ik74827c3huwrPVtHgb1wFn6TM5kAXM++3xWRx0bQegOUc8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Lq87xFdEs3/WbNEyfx8WlWUghz/IL8dTZ2gtPa9j4nU=;
	b=wriTjwKUg82HhgiOZ2DpFK978eUZXcUX3+CP4PrvGx/C+AWGOzfAZN3L+YmLmMbKDW1G
	 c2j4O+aCi3cyAzODZNLCInduIlhDcJm9r3q/8QAka60Wr+aDjre9KrVFAB9X3EdbLxQWR
	 FtGdYx69pRvaRYuvfmbInNjfcLTnptieIf4IO++fl29fS0N5uszniJHXL0ul8UgmPYr2G
	 VyaMI5q83fFcbzw9G4zn3oeMEumtmNnyzhkZ4vFx27EmJ6EYSbNHWY8FJHkLvntG5hV8P
	 M6X/Ga8BVoM+AkTt23loM1y3U2fbGP74DqoRXygmLncakdcB+YO3TxYQM5zlfxgBJ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oaFTKl3Y;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5969A606A681
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5969A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oaFTKl3Y
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71c433693a0so4276323eaf.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273019; x=1797877819; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lq87xFdEs3/WbNEyfx8WlWUghz/IL8dTZ2gtPa9j4nU=;
        b=oaFTKl3Y0Ej+e2ujvvuNQ1/oIledcmAks/oKmkE6nC+SLN3ZMt8yFPycvJ5oNjJaqO
         DJ3uSo7MQj/6GwkqOjO9NqDFOfWaENV7pi7880nw1kLFXVWQBJMIW45q/0fuRXC4Djzi
         7lKO0mrzBFa20NhVEAYncEtIvioZZlP4F/7ZpYUtEq5NXk8HDErvkQWfV/M/r8e6LGfT
         gC6GUFtG5SACl9EWJFTfaHcl2CR5VEQ8Cl7FudVWPrKg8Z6NLdjv7D5QO64kCdM5fTKF
         /K9+IiVVbx80qxGsBPh3cATvpmgySdaEbaxpz79YhXJFhR1bkba+efhSSUfYvR1kUL/J
         XFHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273019; x=1797877819;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq87xFdEs3/WbNEyfx8WlWUghz/IL8dTZ2gtPa9j4nU=;
        b=HLiCgV3SlK6Xpv0KiXijHSBgBtsF74nuwWTMFiiR4++NWLCZ7EdKQ+HfHMM4KKTzWM
         KYp3jQHddMks3CFtvtmfrt2A425XjtD3gV2OwXcfyMYAy9jUTMNsiN70Vh2+Ex/tInfo
         YcvNvWnVZn+io9ClJudWa9nb3bpCEV7wZPdb6qG4UvQCchFK6G3CuKcu0wbFwoUpf3QG
         ncI7FGMAFN47+wcThet7w1VAhbB/cUkRt+/Nam6nLBXylgULy91ToPkX6KGjSOddKe3J
         VCFI0E1yGPGLPdoEKc9D+KbgiOMeYe4d3y1yyL5yrSSPig5EdYYQkDTJm2CCb3uQxseT
         qpfw==
X-Forwarded-Encrypted: i=1; AL+hErHZSmf9Op5QZElkt57js8OhGOsLElYGTS4Z2z/SaR/rl2QdJTYkeA0jFcLVf8vp638Xx7aWzHhooh1CKp1VTKI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kVNh77Sfxzq3RTR9H+T7CdAZGi86u2b0J20IRr9p6MKeUrtgA
	TxEHKjXqLnfNYQXoK1zOFY70jLkd3aN81NbpU4UgS0X6DFy7IUKBdUNrwlY+PdZQI3JBZ465UyY
	4TBiMxQi9sO7P+Q==
X-Received: from jafm13-n1.prod.google.com ([2002:a05:6638:8c4d:10b0:624:4cc5:bbac])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1693:b0:71a:e0bd:ad07 with SMTP id 006d021491bc7-71c623d2cbbmr7093668eaf.42.1797273019010;
 Mon, 14 Dec 2026 10:30:19 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:21 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-3-dmatlack@google.com>
Subject: [PATCH v2 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
run-vmtests.sh reports it as skipped rather than passed.

skip() exits with KSFT_SKIP, but the EXIT trap then calls
ktap_finished(), which exits with KSFT_PASS since every planned test
either passed or was skipped.

Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastructure and scripts")
Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

