Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581448;
	b=uMf3VPvl7HY0qBK0f5Lgzajc2YZ2ZA1AAkhVRtrVGMzbKN0sUudgUynl2mzNANHu0hxX
	 3R/h93epChpdV4UjbAxtnDSombMeh0m0t3dUnLqUy2DEZd1w56f2YbdObmCCKibIXhyQG
	 DKbN4G9cCZMwvwqzOpQy+oOTURZXrhOh9FQMgDWiW/xYeI1u1cyWeQ2OOgFxsSI2PjmiF
	 GNcgVVOwz8RyOcbUqJAT1eG1qX9glPtH8obwu824XayrXCyG0NlCo5SUv6XMhb/ljfhWO
	 NOSrHrjopF+cjX453hELM9mEEjvmEFKWlLpxy9hBHyjbtP+cIuJTGmvZ9CUMQnANUzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=H0K9JBONbW3ExNAUmfomMSErV8kCnQqP3ZAie7KKNHg=;
	b=J+IgpGrMCLpbSTLBHCVpDUQubaIcM7TAvqJxfG/NWCz6FpJGTOZ9KWpP7yFiliMljwZK
	 1oFPcdt5gb6MC0DzCUmj8L7N2Wc7829nZkVX/IILUMlwalWztz6fFcYGbiUqtv0gtm6T+
	 JD4v+9IymmzExLAB9/J3mC9NGeJdtH/4F3syg1fZrhLU0td3JZgcXIzbFZ1e/+HUNoHeI
	 tfPQdnySB7aJ34EfkSvAfWLgYzS86ODmPALWsGzr0jnm26+/C9mhmc9n1o2QLqmK4Nm+v
	 gel8JT+dr3Qk810BoOY7WxBiKg6jSr+2S/15dhy6aPmYFWBEgCybzhfTq+MjeVIt8sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boAt+QWN;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6362F606A322
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 18:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6362F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boAt+QWN
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385c497bf94so628714eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 10:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581447; x=1797186247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0K9JBONbW3ExNAUmfomMSErV8kCnQqP3ZAie7KKNHg=;
        b=boAt+QWNQQ1Oq0dl40tSyDz4muNQVfHMmDlSXrPL/amav07uq5eaclI6pk9LivkVL5
         OzB09vFe+WExv9fCCMScSjlpyQPMyGZ8YNH/zqjhBq0XPiRjlgg/A2U1MI3kmeSmuWqv
         DzUhbjyqewtNUP8z/xsVdQtIucLdJ6RWZtDX0n2i7jYHWoK7hKCN34eVhJGy1T6FFoo1
         laiM0SVZ/u9IJ2iaDqworVt+F2KxtED2benkmiGgJgPHxyjCkmzy5qrWglPvkjrkoQx/
         4D9GOOn6cZ4EdWZ8iUUK6aqdygVIKZXMiQ4zALZOidEZ1W6C4UahRtTYcQutdSakpDjo
         jLHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581447; x=1797186247;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H0K9JBONbW3ExNAUmfomMSErV8kCnQqP3ZAie7KKNHg=;
        b=19qK0wPtl7vLySvlVAiSgRGeohs/gZycDh6uB0p3MJtHSBZHvDEXwjySr7LPrzzma0
         uqpKwoz4XMjqVaJ3x4MT/YgOZej++1m2ERTNOIYxfwlsm52T5CALnREMgRwzYHw3dpGS
         7HkiLwIAm9zakzg8Htza/9SkyxUNxCx3AxjvKB/htlt2J0Q14kCeL86LVvbGjF8ZMs/W
         6B9QbD705gAlYIhlnZS4kMBUeGFYFTAAaJnV2Bd53IqUFduwRdb1EdG2UVFKYZEISm0R
         RbmOIbEkF8HTM5A/tjzRwX4+Q2iLhNTmGrvLmrUPVC0BM+9bhYqt5qdMylYE5XoydBHV
         V3hw==
X-Forwarded-Encrypted: i=1; AL+hErGO2q/PyNNaQiqG5bTazl41uDoopQnzss3KypOROk7pXUzcCxjW6NOXOxK0PiXZykHpfS64pz17K08piiyQuls=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaE28qx+rV0Q5o7sQq2R/cAZguxOZ7g13FfmNPcJnt01Pcq/i1
	2dKCABvsOyH5yV4BjXWuJn6wg4mcr7kojNHMBqttblJZtOoZfXexvcP/
X-Gm-Gg: AZFdTZfDqgYkUP4PEq0t0f1xr0Idq6LGWTtuxo2xfDQsLR6cHSjXxOo8K9IWgddOd4e
	73kzGUnUbzNjTqWtquNcW1gCkgZmiRYK0yNcwvGFHs5ZPOtkbXzPpduJ29S+xQMK5txwGJst4f2
	fOxNXQ72YFf4l+ILSmrGIwMv7vGp6NS4GpVPivPxNlpqGjqC55McaN5wQ1NoL1RRZ7fHGOZlS7w
	NQEN2QmXsP5PR1Io6bt1a0X0U2y4M9NvupZR3jbvNiJ4888ZytxS3otBpdIMxtDGh3YyYSJktzR
	n9S756TL5/CLBQTRHoa9YdFsXNCt5+bYsa01Ev2bhAwDQpBqODtdIRKax/xkz6/oL9e3bY2OJPE
	lXM+lLg3aHJ5iirZyRFV/iaSZgG8HP9na1zG+gmdFlq95IG7/U6QVVP8OEYqWFDsibpGzs7b6ar
	hWwzypuZ/KY6sgkwvnfb7IN9p49rftzrKW8vXy1xskqIs9i+tkxYR516icSMGYIBNBqnmHc28lN
	I71GUllxg/I+PROCn7RubCaLdHiYpUbrE1aZLkEcBrhz8SI2yLRWSY1WVKKSy7Ef+xgU7an8PKA
	YIYuyo6stzpTYsXf0EMP1F2czY+X4lKVDZqRyiVHAp/wbHyw
X-Received: by 2002:a05:7301:4294:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-387521d24d9mr8406632eec.27.1796581447320;
        Sun, 06 Dec 2026 10:24:07 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:06 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 0/6] ASPEED AST2600 SSP remoteproc bring-up on B650D4U
Date: Sun,  6 Dec 2026 23:52:58 +0530
Message-ID: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When OpenBMC Linux stops making progress, platform reliability
engineers need evidence of what happened before the BMC was reset.
A proposed recorder on the AST2600 Cortex-M3 Secondary Service
Processor (SSP) would track an A7 heartbeat and record a stall with
the last breadcrumbs published by Linux. OpenBMC could retrieve the
record after recovery if the reset path preserves it. This RFC asks
for feedback on using remoteproc to load and manage that firmware.
The counter ELF is a bring-up fixture for the interface.

The ASPEED SDK loader, introduced by e2eb082ff25b in the downstream
tree, copies a raw image before its first SSP control write. The A3
datasheet v1.2 (pp. 526–527) describes SCUA04 mapping the DDR base to
M3 address zero in 1 MiB units. Its reset logic and reset event log
leave open when outstanding DDR transactions complete or are
canceled. The RFC requires that condition before every overwrite,
including reload.

The driver walks all PT_LOAD entries before returning success from
sanity checking. It checks file and device-address bounds before
computing segment ends, then checks for overlap. The stack and
observation record are outside the loadable window. The core calls
.prepare() after sanity checking and before resource parsing or
segment loading. The rejecting .load() keeps rproc_alloc_ops() from
installing the default ELF operations and replacing the SSP-specific
.sanity_check. Both load and start are blocked.

Questions for review

  1. On A3, what stop or reset completion condition guarantees that
     outstanding SSP DDR transactions have completed or been canceled
     for a previously active core? If a status bit or delay is required,
     what does it guarantee and what bounds it? Do the SDK's 1 ms
     delays cover DDR completion or control timing? What ordering and
     cache handling are required for reload?
  2. Is .prepare() the appropriate boundary for taking ownership and
     establishing quiescence before loading? How should a future
     driver handle a failed stop during unbind or teardown?
  3. Does the draft binding describe the SCU and reserved DDR resources
     appropriately? The 32 MiB window and 16 MiB allocation alignment
     are SDK lab choices. The default board DTB has no lab SSP node.

The first two patches carry the B650D4U board prerequisites for
Linux 7.4-rc1. The remaining four cover the SSP binding, fail-closed
driver, counter source and opt-in lab DTS.

Validation

  * Physical ASRock Rack B650D4U, AST2600 A3, with
    7.4.0-rc1-ssp-rfc-v1-g2409f80e903a. The lab FIT RAM-booted and
    reserved 0x99000000–0x9affffff (32 MiB, no-map), clear of the live
    16 MiB CMA pools at 0x9d000000 and 0x9e000000.
    remoteproc0 registered as secondary-service-processor. The
    66,200-byte counter ELF matched its SHA-256. One manual start
    reached .prepare(), logged "SSP DDR quiescence is unverified",
    returned -EOPNOTSUPP (-95), and left state offline. This verifies
    the rejection path. Counter execution, DDR quiescence and record
    retention remain untested.
  * On the 7.4-rc1 rebase, offline ARM W=1 driver-object builds,
    default and lab DTB builds, SSP schema validation, counter ELF
    build and vector inspection, and the QEMU gate test passed. The
    later Kconfig help-only edit was outside the board-tested FIT.
    This copy of the RFC was reconstructed from the surviving sources
    after the original temporary patch directory was lost.
  * Earlier physical 6.18.47 lab run
    (6.18.47-ssp-lab-00196-gd899c05edb9d-dirty): the same fail-closed
    outcome. This is separate from the 7.4-rc1 result.

To build the counter from the root of the tree:

  fw=tools/testing/selftests/firmware/ast2600-ssp
  arm-none-eabi-gcc -mcpu=cortex-m3 -mthumb -I drivers/remoteproc \
      -c "$fw/counter.S" -o counter.o
  arm-none-eabi-gcc -E -P -x assembler-with-cpp -I drivers/remoteproc \
      "$fw/counter.lds.S" -o counter.lds
  arm-none-eabi-ld -T counter.lds counter.o -o ast2600-ssp-counter.elf

Build aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dtb explicitly and
enable CONFIG_REMOTEPROC and CONFIG_ASPEED_AST2600_SSP_REMOTEPROC.
With the counter ELF available to the firmware loader, one manual
start on the SSP instance should return -EOPNOTSUPP at prepare.

AI assistance was used, Driver Design Decisions & Development, offline checks and
patch text & The board runs were performed by the submitter.

Prasanth Kumar Padarthi (6):
  dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
  ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
  dt-bindings: remoteproc: Add ASPEED AST2600 SSP
  remoteproc: Add fail-closed AST2600 SSP bring-up driver
  selftests: firmware: Add AST2600 SSP counter test image
  ARM: dts: aspeed: Add opt-in B650D4U SSP lab DTB

 .../bindings/arm/aspeed/aspeed.yaml           |   1 +
 .../remoteproc/aspeed,ast2600-ssp.yaml        |  35 +++++
 arch/arm/boot/dts/aspeed/Makefile             |   1 +
 .../aspeed-bmc-asrock-b650d4u-ssp-lab.dts     |  26 ++++
 .../dts/aspeed/aspeed-bmc-asrock-b650d4u.dts  | 135 ++++++++++++++++++
 drivers/remoteproc/Kconfig                    |  13 ++
 drivers/remoteproc/Makefile                   |   1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c       |  98 +++++++++++++
 drivers/remoteproc/aspeed_ast2600_ssp_elf.h   |  84 +++++++++++
 .../remoteproc/aspeed_ast2600_ssp_layout.h    |  12 ++
 .../selftests/firmware/ast2600-ssp/counter.S  |  40 ++++++
 .../firmware/ast2600-ssp/counter.lds.S        |  18 +++
 12 files changed, 464 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp_elf.h
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp_layout.h
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.S
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.47.3

