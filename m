Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172010;
	b=4fIrzWXf9Slwe1VpoaTtUwdbBE7NSQ2E3/Zfs41IBTAT2zFVfbF4Eh2D3YhXS5VOpMaa
	 H11pUNSnR7EjQ6PqKtUiXhmplunU+fx20RL2qqWvfeo7mQuG7XaAPgFx0s/YShrdnlTQZ
	 lZW7yok++tGVljwALMrHR9whZITxMmjLY6UzL+fHbWHUZM9rylcPiIaults76qCStbhyM
	 zQ9mVAw475rTCiRf7Q05ZUkX7qDaoE2gQRKdDH4x6BOKIXVK65nN5VGYRfFwi097kKqJu
	 DL4qyDQptAu9qsPFGKq3oWOZzzurQsuc4r5Hy12pbH2pvGGleuU+I+D3G97tVa1+nSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=I7Ll2sM0uFEixR8B/jbdGEoKLsEc39/xwwBXET/rBtQ=;
	b=TFbdhjt283/OtcVfTGCQ+1FEM48hCNb4S4dyK5uz0o5XfUGoWvkFY6xY1F6SaIW86iG6
	 qgTr3OAClktXLS8g3I/DHknmEaHoFWaqWMuUasGEJEVI27DcTppoi390wwbKheSXnGgn1
	 8K/iuqDuAahlRomh/yhtGjTNnORiXUvV8lViupipwlV6dc2r5U4bK/GUu0f+C5/2HuIKy
	 m9Xd3fzNnolqBPdZ+IbCT8GRj/ofNc+tNMmgpeAAN78QFMP8jlGf1DFTkG/YvAbpx1/BR
	 XlQx1hdl/0CiaxWS4jIDy0Xnpgr6Bf6ZmcKO4V9KqXiYWlqCFQ1vlk1vCGTbrFWUdxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=okKndrvP;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10596606A33E
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 00:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10596606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=okKndrvP
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c467e19391so17400956b6e.3
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 16:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172009; x=1796776809; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7Ll2sM0uFEixR8B/jbdGEoKLsEc39/xwwBXET/rBtQ=;
        b=okKndrvPZ4Feya0N1Fh5bhsDwuAcWHHQm9t4jQgSiPCEgLWUue2h6L2FSgc0iyHAo9
         kwHtbsNWmEAKujssoWGrAtetsS2h5gIL1W9g6RM+mFEV4/6P5lBEgpxn/i3pGkAhIASc
         aeVM7ecU6BhttfRl2Fm+unU+Bb80emclG8jjFxV98O0We4eGKttZefM9CBKo1FjRlCck
         yU/qJF5u+eB5HIQYI5KRQhTSZcQqpL7a3e9NRb11/3CXgtDSFU+BZLrpNRHclYFoML3H
         elEpLGBQo4gO+3j0YY6q2M+ezoeCEuGil5iF5oiP3LN/EvdW1zex06DrFEmDTyihm3R8
         5v3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172009; x=1796776809;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7Ll2sM0uFEixR8B/jbdGEoKLsEc39/xwwBXET/rBtQ=;
        b=i2PBXqyWFXmclT6n3cEhuD28k3+fa3EnjhuLCkwocly5GprP58rVwxeKKvo2gnxv8Z
         MmOrpjXzWhZiosXhDZ3jIaugV8HHC0amZqYu6kARXdqTODP95OuPnv3j6S2vuQTRv4lj
         25viypgv8Ra/r8edO+TzuaSyrKiVwjV9vFNgwM/Bze9uVrqWSKdsHkYeTcjwnTstiH5C
         /ix30xQY8UcoViY2ebl00tGn1Sn5+tn5sSpABlg3oV8jpSo7VrAasnLGBoN+8FViaJei
         iVoL3qCvA2olv/kjKOR98v+UdnzFMwtiKUj4H9eM4rV2r3Rz4h7PV5JUbNAQJGjzedTb
         jchQ==
X-Forwarded-Encrypted: i=1; AL+hErHWU9pvOqX88FKLejaQ8/vtAopHuhvLDt74knqrnzvkunL4fZNrZSjR9WevKK3L1NHoNYWK+7V2W5sAYbwJGl8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8k7U8XBTpfaS4auprAUQfQRq+BXKk9irmzKrNMYmPMXTBSsrw+
	ZSA+eI1OkYSPWFCavmm123R+mY9R/qrAk64f+levHwInMMhRHTDUdTNp9fNrWlE9La7gwSqFMbF
	1A9Fk3e9eNVc4iQ==
X-Received: from jahd12.prod.google.com ([2002:a05:6638:86cc:b0:61b:3a7f:4e5e])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4fe3:b0:4b9:e6ab:d07a with SMTP id 5614622812f47-57a0a503358mr41224205b6e.26.1796172008690;
 Tue, 01 Dec 2026 16:40:08 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:46 +0000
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
Message-ID: <20261202003955.3607156-10-dmatlack@google.com>
Subject: [PATCH 09/18] selftests/liveupdate: Run tests in subdirectories from run-vmtests.sh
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

Make run-vmtests.sh also run every test defined by a
<dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
added without changing the list of tests in run-vmtests.sh.

Replace slashes in test names with underscores when naming log files,
since such test names include the subdirectory.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/run-vmtests.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index c3d828cfd63b..2460ac955511 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -22,6 +22,13 @@ TEST_NAMES=(
 	"luo_stress_sessions"
 )
 
+# Tests in subdirectories are described by <dir>/<name>.vmtest.sh
+for test_def in "$SCRIPT_DIR"/*/*.vmtest.sh; do
+	[ -f "$test_def" ] || continue
+	test_def=${test_def#"$SCRIPT_DIR/"}
+	TEST_NAMES+=("${test_def%.vmtest.sh}")
+done
+
 function usage() {
 	cat <<EOF
 $0 [-k] [-o output_dir] [-h]
@@ -73,7 +80,7 @@ function main() {
 
 	for arch in "${TARGETS[@]}"; do
 		for test_name in "${TEST_NAMES[@]}"; do
-			log="$output_dir/${arch}_${test_name}.log"
+			log="$output_dir/${arch}_${test_name//\//_}.log"
 
 			printf "  -> %-8s %-24s ... " "$arch" "$test_name"
 
-- 
2.56.1.911.g883d8bcb20-goog

