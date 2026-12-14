Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273029;
	b=0EFhSFv2JCi/oKIZykdYuc0dJutHJ6eZBeBnoA5Ur8Dgsd86JTJn4g/YB9E9LOT0A1CX
	 im64iqQfFDtM0kqigP09VZ0dCVcpP8yDJyZxTX9WwNjLvsaBZUz8sNHp2nbvPlnAY6TdF
	 91xi+1+ullWWjkKSaacZKVN4uGvDVWSWkX1uVrNfFDV0Rj5cD5wXltIdo9DgO0EkKrlVU
	 Cd0/T1b8i3B8SmshXGX4BgMtHt1HZo3a7QTJGA5xDVUxskqsRG8hOxOCeDu2ASrefc0S3
	 GpfOYcWYIkRYm4t1sgGNpeWCEJW88drbR4/pQHvbyErJxAuduwy8hDlWXXGeTbS7vdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cyUTqxLx8elpKd2CFDfuY4tOma+2a3f+IeeVzMyVzAA=;
	b=iTiLau7qLn+6ST3qdUdfmhLfVcSR/k/ELXxvLxsS+4PxCE4ZxctSBDcdL+cnH3u4Ek13
	 grnuB8R3HrFjJXwIldUxK9rgC8YS88509DZ+rTfYC0kXZoZ8D+XcJiVj2taht0m3Yuz9C
	 zg7dDC5uCR6XBD01eOHWJndJJHZSIH+Yips53WEBSJpmNAnnHoL5YoqBxZD4QjT9dNkf9
	 adlonKqhj21RIUaWf89howQ/wCzIL+YENSGTq9mwIjn4R3CqUjO2jUSKtz+hR0K+Lx7zS
	 l/4KgyjYvHa1XLaaOwmFJO81ZEubwwpcQiwDdYQMawgQnuXOlnZ+P3RE8Gq+rUYx8xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NiyPXnbi;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8498860A3827
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8498860A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NiyPXnbi
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4ab8b4887d4so2716529b6e.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273027; x=1797877827; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cyUTqxLx8elpKd2CFDfuY4tOma+2a3f+IeeVzMyVzAA=;
        b=NiyPXnbi+FmJdwXc9sAF79XgXgY8A+BJvLQ3+7/KDxpPGxmeF2vcwh1kF1jUQ/+7vN
         bVCj/grWPjX94eCEhmTFYeScP52R7hGTzR5BT61Q8WdUf8OQkJJV7k1sm5uVZR2i/OYI
         EWRfinKc7BJH2vx0DDRdXryuPpp6HQ4WJ1sTUsd81OaHN0P4I6jcsPRbjKHgM6KJs1rr
         7gpXMF54wWI9MP8D6UTadiLjvuJ0i/5ZbH5K7x99S3UMCqnYvMC9ADaUuRFiVmvClG6W
         XWk/kRG1XMJxukPmLKwziokdzcZP0ur6y4JfA0w8eWNtSHTy07ScgCNYG+9wiQ1cybN4
         DqWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273027; x=1797877827;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cyUTqxLx8elpKd2CFDfuY4tOma+2a3f+IeeVzMyVzAA=;
        b=07UT+Xhq+QqfssUCf5kEBOLskakokMJV1pcWJEicLD2OtZTOjSBJLXkLQUz4Fvp7vn
         mvLvkpJrgnEmFqr4xZXPP8BF+Ch3Cal0pUNM90srhtolqY5MPt/Yp+PTS6y0NZV7tz7y
         bQGkTwy69TBjC0SIuY9IxDSoY/akOOE80yScoTYPXU9p8OJWioq0WTZ9+7MhyPuWUbDl
         xxxa8NW5CEI6/EfpMTc8muiFhif55KTW8Im8oDoWIwvdVhliQsnKbtdP3ExT1WkxK4d/
         Xaa1k7xCQYrzmTVwBx5z8KvRqtbFexH8spN73Nqr+6WQwLEozdvfmHjVAOt0BxhR9Kri
         e0Tw==
X-Forwarded-Encrypted: i=1; AL+hErHPiVPtiMeTau4NmBVP7nBWZabp5oCG7/vP5uFGYTqIgwNwRui2CaREMN5NFjRKJT5bBHkx7K17gWuHmI9SPn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aa5QV63tkBC4P7DbkZVdCfb0r0TVHFnrCO01MFmUz+VUsklh3
	sL2ePvthryySZ8kH5pTYoBQIeoXs8Zix5AfZh2QfUKi+RLr8hMtKi8iYW5aWn/E+6D69+Qvoap1
	csntaxOS0MDT+Ew==
X-Received: from oigu19-n1.prod.google.com ([2002:a05:6809:5d3:10b0:4bf:8346:d667])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1527:b0:57e:c958:59a0 with SMTP id 5614622812f47-57fedc7bc4amr7508854b6e.46.1797273027260;
 Mon, 14 Dec 2026 10:30:27 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:28 +0000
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
Message-ID: <20261214182938.3188494-10-dmatlack@google.com>
Subject: [PATCH v2 09/18] selftests/liveupdate: Run tests in subdirectories
 from run-vmtests.sh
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

Make run-vmtests.sh also run every test defined by a
<dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
added without changing the list of tests in run-vmtests.sh.

Replace slashes in test names with underscores when naming log files,
since such test names include the subdirectory.

Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/run-vmtests.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index 834da0594fd7..20e2bfb8f875 100755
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
2.56.1.987.g2ec0ab4260-goog

