Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278579;
	b=k7VDX4GvOqu+2l4/DSyF+0XIsE0GsIyTZy9iLcnjDKJMXAJAJXWouc66oT7LfGY8OA7H
	 hKrJh1X2jP0QnTbB8R2zC2MQUc8yMlLvInzkh7hHjXbzKRd9vIl17vYeMNc1k8avq1HQi
	 MKbkmXrk2dV+XMQ/8cYzG3xL8Nvj/08P4hJUUywj1DFtYG9qCSNUU6ZBobW6xPaVk6/8z
	 nuZ3FHNdO+inwt4QpBm7/qHFx5qQ7FDnoUpQjJ2L05k7HOMddxEc/cYEeiIjIIqemdPDQ
	 EKd5P9osCf9usPMX5emK3wSid/tGbSCtn/LmaNgiKWqiHHnxdPmddeU/neJ2YCjc9bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/YFWnV8iZbo5O8U99osnA5U8EAbQBpZBJVy7+GS1r9U=;
	b=ZzvHlYyq84gvpuObVy6bThr0yMQj+5Iuw1+psPMEoh1oKbnfV/1nCjSgB+6pKs+1ZC9Z
	 gXCJggDRzDJaVvWUExSpj03iN0yc4Sj7KfdJ1lftBzsk69bIcO6PkNbyOekMBjx68VoVV
	 AAWBAaGqtu97dgMcWcjbM6RrH9FvEJwgklJOzHOmAWFhzJBA+XfIuZhV1nOAuyfxYKuAT
	 6hS+VGjCVO6ZddQMoV9473ja+sqcqHprQPWR1hBqMq4iy+EHhAyjxEDfxOon7uLVwaYcF
	 VAtU3IREuuk68kEmuLzuykaZibjbQgS+JdyFXuhUnBWsz0/E0k9dacjQ+vmRNN8gAiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1iZ5Fer;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E43606A322
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E43606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1iZ5Fer
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so16241905ad.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278579; x=1798883379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YFWnV8iZbo5O8U99osnA5U8EAbQBpZBJVy7+GS1r9U=;
        b=n1iZ5Fer7OY6l3GnQXE1ji0QtqP1ai/DrNFGRdYzXeA4ZxFg8v5mXH98VFerYfzOqY
         JJa3/tugFtpZKRr4flc/KAZPgolbIDuqaQWGtqpzdM5vHZIBBu6eLlfLkOPwuX5c1xrH
         BxAu0zirS2gf3YakVMZ+xTWn45Q/08SGttsb4cQqrP5V33dzEoixNnUDNQPC4uXmiHbS
         bwhHqkjwZXw1Ufh6Rsu+SDfkao5n74X5if0k0a8nLUjKxnyKeJFuDTSeib1Bzh6yEpvL
         3U1kzYFKtNLZSWJ4RZqJGEtD8xjxyGunPtmfBIESeli6JmF0UoE09aPZk9oFODRKuxb1
         9GyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278579; x=1798883379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/YFWnV8iZbo5O8U99osnA5U8EAbQBpZBJVy7+GS1r9U=;
        b=W6b+tCXs/61UwZij86mTzws3E1Ui8aSMMFieUlu1OHtI0gblyJSVIXsTD2KyHuzD3/
         avbvkY0BEZnddpeKeHuj9VHj4GNFPwN+8bBmWq9MLaaaPQ5K1jEoaqX7cJABfqycfdMK
         atdjJAnHO2pjLa4rZQLi0BmMYvmflDXKt2Ea8n7f6uw+z8R3rxEkhY1fhjfqCpdyD9WG
         YfBHVHqFd+gPYJ8Nlzh8bhls9WZxjKejeVVIdQW0b7Koa5diH9ZWyIRSjsf9/ce3BQDm
         sJweLbhUnxqDVe5TVNbQ9XICGbHC72uZfiEU/GN9n+7TFGAAaYjFeYCxxK8trEN1hAw6
         aHNw==
X-Forwarded-Encrypted: i=1; AL+hErEcPbOudtay1tAC2X8ObSa/fOc7YhY8TF0RmkMeS2YkQ/EB+O/xBJQg1SRTyO6n8DMl1Ot0m2BEkl7M9MEh5dM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEERDWmd5aDcGp+8cmV2QRygcB/cAPMKnB2+NHHcn8+7sbKho6H
	s6UgAeck/BxRx6xI/VZACE4pkoefr/WLR9pCoqXPPbMM4k08OEp7b6aq
X-Gm-Gg: AZFdTZdw/m9fRZs19oZfMcG+K+xa4p3I35M2zf3GdajpGqZ0jIXv6FbY2na8lmUuZUH
	2PF6r/jWtCWxKELCMfmEjIw10D3NkXCqexQ4j4GIabsAVyvPPZTMxCpqQ8/K9M22PYq6HOFre4X
	uoEY4LJkjR0jVQq8a9Ekw1LR2U6emGiXAmZA99dqTbBud9oRWZy9NHBrDUT5y1r7dfm8SPlvXlV
	O20Dt1LA77dqryLU33izfep84oXphOxMkKU1+0oBbHhzSq7pXjJubsluCOVsXAVSSrU1saWisdh
	NjBRBg43G6JUswc2DftKW66rCjhA70fE4hqhlEri/WH7aNkzIzUyYEBBGtRtenFjELuGIlej6fX
	we4oPg9IYv8aRWqglSgXNLAxU8/Kkcg0VTQkhWWm3UT8XRztbRwskYXNIHHCuPNqWSJ+QDJNwhW
	tnetajEtUs1OzMU28rJFtxtSlqQ9rYvwNpBy3g/PQNs3Hkc1mxV/mFHfwhUEV+xOIJYFze2W9dx
	I6tHrUVnqqljt8iNxVDyApl4KzxSUc+esl6RmiJ2pRtCHeZUE28I80Ou/gCQKLaTzY7+MNac0MW
	D0Xow7g2J1BJPyY/ugMg0h78khQls92YE+Y2QMflHD/gF1ip2jhXFznaL2o6z9G9Wa9exzr4yIL
	+gK8Gc1s50liCg77xsld4sM30HEfNNrYsphq2CvApeOfsTPnYBdgGd5ZBg0zqmr92
X-Received: by 2002:a17:902:d4c4:b0:2ef:da34:7573 with SMTP id d9443c01a7336-2f765888986mr105689245ad.13.1798278578792;
        Sat, 26 Dec 2026 01:49:38 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:38 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 14/17] rcutorture: Test NMI summary field validation
Date: Sat, 26 Dec 2026 17:48:02 +0800
Message-ID: <20261226094805.1081268-12-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

A malformed summary must fail the check rather than pass.  Check
summary field syntax, sample totals and callback counts, including
decimal values beyond awk's exact numeric range.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index 6d170bd64e096..30cb68094e296 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -76,6 +76,47 @@ srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=1
 srcud-torture:--- End of test: SUCCESS
 EOF
 
+check missing-callback-count 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check duplicate-field 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2 calls=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check malformed-counter 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=broken samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check negative-counter 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=100 samples=-1 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check invalid-too-old-flag 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=2 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check excess-object-samples 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=1 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+
+# Adjacent integers across awk's double-precision boundary.
+exact_count=9007199254740992
+next_count=9007199254740993
+check large-callback-count-match 0 calls <<EOF
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=$next_count callbacks=$next_count
+srcud-torture:--- End of test: SUCCESS
+EOF
+check large-callback-count-mismatch 1 calls <<EOF
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=$exact_count callbacks=$next_count
+srcud-torture:--- End of test: SUCCESS
+EOF
+check large-sample-count-exceeds-reads 1 readers <<EOF
+srcud-torture: NMI coverage: reads=$exact_count samples=$next_count too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+
 if test "$nfailed" -ne 0
 then
 	exit 1
-- 
2.43.0
